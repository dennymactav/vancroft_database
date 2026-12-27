require('dotenv').config();

console.log('port', process.env.DB_PORT);
const express = require('express');
const http = require('http');
const { Server } = require('socket.io');
const cors = require('cors');
const path = require('path');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const PORT = process.env.PORT || 2000;

const app = express();

// ✅ Create HTTP server & Socket.IO instance
const server = http.createServer(app);
const io = new Server(server, {
    cors: {
        origin: '*',
        methods: ['GET', 'POST'],
    },
});

app.use((req, res, next) => {
  res.on('finish', () => {
    console.log('REQ', req.method, req.originalUrl, '->', res.statusCode);
  });
  next();
});
// ── Security Middleware ──────────────────────────────────────────────
app.use(helmet());
app.use(cors());

// ── Rate limiting on auth endpoints ─────────────────────────────────
const authLimiter = rateLimit({
    windowMs: 15 * 60 * 1000, // 15 minutes
    max: 20,                   // limit each IP to 20 login/register attempts per window
    message: {
        success: false,
        message: 'Too many requests, please try again later',
    },
    standardHeaders: true,
    legacyHeaders: false,
});

// ✅ skip JSON parsing for multipart upload routes BEFORE the global json parser runs
const multipartRoutes = ['/lawyer/insert', '/lawyer/update_lawyer'];

app.use((req, res, next) => {
    if (multipartRoutes.includes(req.path)) {
        return next(); // let multer handle these later, in the route itself
    }
    express.json({ limit: '50mb' })(req, res, next);
});

app.use((req, res, next) => {
    if (multipartRoutes.includes(req.path)) {
        return next();
    }
    express.urlencoded({ extended: true, limit: '50mb' })(req, res, next);
});

// ── Auth Middleware ──────────────────────────────────────────────────
const { protect } = require('./middleware/auth');

// ── Route Imports ────────────────────────────────────────────────────
const authRoutes = require('./routes/auth');
const usersRoutes = require('./routes/users');
const concriegeRoutes = require('./routes/concriege');
const assignRoutes = require('./routes/assign');
const lawyerRoutes = require('./routes/lawyers');
const clientRoutes = require('./routes/client');
const connectChatRoutes = require('./routes/connectChat');
const skillRoutes = require('./routes/skill');
const paymentRoutes = require('./routes/payment');
const chatRoutes = require('./routes/chat');
const chatListRoutes = require('./routes/chatList');


// ── Public Routes (no auth required) ────────────────────────────────
// Auth endpoints: login, register, refresh-token, logout
app.use('/api/auth', authLimiter, authRoutes);

// Legacy login/register routes (backward compatible)
app.use('/users', usersRoutes);

// Static files
app.use(
  '/uploads',
  (req, res, next) => {
    res.setHeader('Cross-Origin-Resource-Policy', 'cross-origin');
    next();
  },
  express.static(path.join(__dirname, 'uploads'))
);

// ── Protected Routes (require valid access token) ───────────────────
app.use('/concriege', protect, concriegeRoutes);
app.use('/assign', protect, assignRoutes);
//app.use('/lawyer', protect, lawyerRoutes);
app.use('/lawyer',  lawyerRoutes);
app.use('/client', protect, clientRoutes);
app.use('/connectChat', protect, connectChatRoutes);
app.use('/skill', skillRoutes);
app.use('/payment', protect, paymentRoutes);
app.use('/chat', protect, chatRoutes);
app.use('/chatList', protect, chatListRoutes);

// ── Socket.IO Authentication ─────────────────────────────────────────
const { verifyAccessToken } = require('./utils/tokenService');
const presenceService = require('./socket/presenceServices');
app.set('io', io);

io.use((socket, next) => {
  const auth = socket.handshake.auth || {};
  const query = socket.handshake.query || {};

  // 1) Logged-in user: verify the access token
  if (auth.token) {
    try {
      socket.userId = verifyAccessToken(auth.token).id;
      return next();
    } catch (err) {
      return next(new Error('Invalid token'));
    }
  }

  // 2) Guest: no token, read-only (can watch presence, cannot be tracked as online)
  if (auth.guest === true || auth.guest === 'true') {
    socket.isGuest = true;
    return next();
  }

  // 3) Temporary fallback for old clients that send a plain user id
  const legacyId = auth.userId || query.user_id || query.id;
  if (legacyId) {
    socket.userId = legacyId;
    return next();
  }

  next(new Error('Authentication required'));
});

io.on('connection', async (socket) => {
  const isGuest = !!socket.isGuest;
  const userId = socket.userId;

  console.log(`${isGuest ? 'Guest' : 'User'} connected: ${userId ?? '-'}`);

  // Only real users get a personal room (guests have no id)
  if (!isGuest) socket.join(String(userId));

  // Guests and users can both ask who is online
  socket.on('check_presence', (data = {}) => {
    const ids = data.user_ids ?? (data.user_id != null ? [data.user_id] : []);
    socket.emit(
      'presence_list',
      ids.map((id) => ({
        user_id: Number(id),
        status: presenceService.isOnline(id) ? 'online' : 'offline',
      }))
    );
  });

  socket.on('message:send', (data) => {
    if (isGuest) return; // guests cannot send messages
    io.to(String(data.receiverId)).emit('message:receive', data);
  });

  socket.on('disconnect', async () => {
    console.log(`Disconnected: ${userId ?? 'guest'}`);
    if (isGuest) return;

    const wasLast = await presenceService.setOffline(userId);
    if (wasLast) {
      socket.broadcast.emit('user_status', {
        user_id: Number(userId),
        status: 'offline',
      });
    }
  });

  // Only real users are marked online
  if (!isGuest) {
    const isFirst = await presenceService.setOnline(userId);
    if (isFirst) {
      socket.broadcast.emit('user_status', {
        user_id: Number(userId),
        status: 'online',
      });
    }
  }

  // Everyone gets the current online list
  socket.emit('online_users', {
    user_ids: presenceService.onlineIds().map(Number),
  });
});
const registerChatSocket = require('./socket/chatSocket'); // use your real filename

app.set('io', io);
registerChatSocket(io);

// server.listen(PORT, () => {
//     console.log(`Server running on port ${PORT}`);
// });

server.listen(PORT, '0.0.0.0', () => {
  console.log(`Server running on port ${PORT}`);
});