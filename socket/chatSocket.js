/**
 * Chat sockets — one file serving both clients:
 *
 *  Flutter app (REST saves the message, socket only relays it)
 *    in : join_chat, check_presence, chat_message
 *    out: chat_message, user_status, user_joined, user_left
 *
 *  Your existing protocol (socket saves the message via ChatList)
 *    in : send_message, send_attachment
 *    out: receive_message, message_ack, message_error
 *
 *  Legacy presence events still emitted: user:online, user:offline
 */
const { verifyAccessToken } = require('../utils/tokenService');
const presence = require('../services/presenceService');
const ChatList = require('../models/ChatList');

// Keep true until every client sends a JWT (`auth: { token }`), then set
// ALLOW_UNAUTHENTICATED_SOCKETS=false in .env to stop trusting a client-sent userId.
const ALLOW_UNAUTHENTICATED = process.env.ALLOW_UNAUTHENTICATED_SOCKETS !== 'false';

const toInt = (v) => {
  const n = parseInt(v, 10);
  return Number.isNaN(n) ? null : n;
};

const watchersRoom = (id) => `watchers:${id}`; // sockets that want to know id's online status

const validChatId = (c) => c !== undefined && c !== null && c !== 'null' && String(c).trim() !== '';

/**
 * A conversation can be addressed two ways, and different clients know different
 * things, so a socket joins EVERY room it can derive and messages go to all of
 * them (Socket.IO delivers once per socket even if it is in several of the rooms):
 *   - chat:c<client>-l<lawyer>  — Flutter (always knows both ids)
 *   - chat:<chatId>             — clients that only know the chat id
 */
function resolveRooms({ clientId, lawyer_id, chatId, userId, targetId }) {
  const rooms = [];
  if (clientId !== null && lawyer_id !== null) rooms.push(`chat:c${clientId}-l${lawyer_id}`);
  if (validChatId(chatId)) rooms.push(`chat:${chatId}`);
  if (rooms.length === 0 && targetId !== null && targetId !== undefined) {
    const [a, b] = [userId, targetId].sort((x, y) => x - y);
    rooms.push(`chat:${a}-${b}`);
  }
  return rooms;
}

/** Rooms for this payload (joined if new). Throws if the conversation can't be determined. */
function ensureRooms(socket, payload = {}) {
  const fromPayload = resolveRooms({
    clientId: toInt(payload.client_id),
    lawyer_id: toInt(payload.lawyer_id),
    chatId: payload.chatId ?? payload.chat_id,
    userId: socket.userId,
    targetId: socket.targetId ?? null,
  });
  const rooms = [...new Set([...(socket.convRooms || []), ...fromPayload])];
  if (rooms.length === 0) throw new Error('Conversation not specified');
  socket.join(rooms);
  socket.convRooms = rooms;
  return rooms;
}

module.exports = function registerChatSocket(io) {
  // ── Authentication ────────────────────────────────────────────────
  io.use((socket, next) => {
    try {
      const q = socket.handshake.query || {};
      const auth = socket.handshake.auth || {};
      const token = auth.token || q.token;

      let userId = null;
      if (token) {
        userId = toInt(verifyAccessToken(token).id); 
        console.log('Socket authenticated userId:', userId); // throws if invalid/expired
        // throws if invalid/expired
      } else if (ALLOW_UNAUTHENTICATED) {
        userId = toInt(auth.userId ?? q.user_id);
      }
      if (userId === null) return next(new Error('Authentication required'));

      socket.userId = userId;
      socket.targetId = toInt(q.target_id);
      socket.chatId = q.chat_id || null;
      socket.convRooms = [];
      next();
    } catch (err) {
      next(new Error('Invalid token'));
    }
  });

  // ── Connection ────────────────────────────────────────────────────
  io.on('connection', (socket) => {
    const userId = socket.userId;
    console.log(`User connected: ${userId} (${socket.id})`);

    // IMPORTANT: register every handler BEFORE any `await`. Clients emit
    // join_chat the instant they connect; handlers attached after an await
    // can miss it.

    // ───────────── presence / rooms ─────────────

    socket.on('join_chat', async (payload = {}) => {
      try {
        const targetId = toInt(payload.target_id) ?? socket.targetId; // other person's USER id
        socket.targetId = targetId;
        const rooms = ensureRooms(socket, { ...payload, chat_id: payload.chat_id ?? socket.chatId });
        if (targetId !== null) socket.join(watchersRoom(targetId));

        socket.to(rooms).emit('user_joined', { user_id: userId });

        if (targetId !== null) {
          socket.emit('user_status', {
            user_id: targetId,
            status: (await presence.isOnline(targetId)) ? 'online' : 'offline',
          });
        }
      } catch (err) {
        console.error('join_chat error:', err.message);
      }
    });

    socket.on('check_presence', async (payload = {}) => {
      try {
        const targetId = toInt(payload.user_id);
        if (targetId === null) return;
        socket.join(watchersRoom(targetId)); // get future changes too
             console.log('cek presence chatsocket');
   
     const emit=   socket.emit('user_status', {
          user_id: targetId,
          status: (await presence.isOnline(targetId)) ? 'online' : 'offline',
        });
      } catch (err) {
        console.error('check_presence error:', err);
      }
    });

    // ───────────── Flutter: relay only (REST already saved it) ─────────────

    socket.on('chat_message', async (data = {}, ack) => {
      try {
        if (!data.message && !data.text && !data.last_message && !data.client_message && !data.attachment) {
          throw new Error('Empty message');
        }
        const rooms = ensureRooms(socket, data);

        const message = {
          ...data,
          sender_id: userId, // never trust a client-supplied sender
          created_at: new Date().toISOString(),
        };

        // Other participant(s) only: the Flutter screen already shows its own bubble.
        socket.to(rooms).emit('chat_message', message);
        if (typeof ack === 'function') ack({ ok: true, message });
      } catch (err) {
        console.error('chat_message error:', err.message);
        if (typeof ack === 'function') ack({ ok: false, error: err.message });
      }
    });

    // ───────────── Your protocol: socket saves the message ─────────────

    socket.on('send_message', async (payload = {}) => {
      const { tempId } = payload; // (was undefined before -> ReferenceError after the save)
      try {
        const text = typeof payload.text === 'string' ? payload.text.trim() : '';
        if (!text) throw new Error('Empty message');

        const chatId = payload.chatId ?? payload.chat_id ?? null;
        const rooms = ensureRooms(socket, payload);

        const message = await ChatList.create({
          chat_id: chatId,
          lawyer_id: toInt(payload.lawyer_id),
          client_id: toInt(payload.client_id),
          text,
          type: 'text',
          status: 'sent',
        });

        if (validChatId(chatId)) await ChatList.updateLastMessage(chatId, text, true);

        // Same behaviour as before: everyone in the conversation (sender included)
        // gets receive_message, and the sender also gets the ack for its tempId.
        io.to(rooms).emit('receive_message', message);
        socket.emit('message_ack', { tempId, message });
      } catch (error) {
        console.error('send_message error:', error);
        socket.emit('message_error', { tempId, error: 'Unable to send message' });
      }
    });

    socket.on('send_attachment', async (payload = {}) => {
      const { tempId } = payload;
      try {
        const { fileName, fileType, fileUrl } = payload;
        const chatId = payload.chatId ?? payload.chat_id;
        if (!validChatId(chatId) || !fileUrl) throw new Error('chatId and fileUrl are required');

        // A blob:/data:/file: URL only exists on the sender's device, so every
        // other participant would get a broken file. Upload first (REST/S3),
        // then send the resulting public URL here.
        if (/^(blob|data|file):/i.test(fileUrl)) {
          throw new Error('fileUrl must be an uploaded URL, not a local blob/file URL');
        }

        const rooms = ensureRooms(socket, payload);

        const message = await ChatList.create({
          chat_id: chatId,
          sender_id: userId, // from the verified connection, not the payload
          type: 'attachment',
          file_name: fileName,
          file_type: fileType,
          file_url: fileUrl,
          status: 'sent',
        });

        await ChatList.updateLastMessage(chatId, `📎 ${fileName}`, true);

        io.to(rooms).emit('receive_message', message);
        socket.emit('message_ack', { tempId, message });
      } catch (error) {
        console.error('send_attachment error:', error.message);
        socket.emit('message_error', { tempId, error: error.message || 'Unable to send attachment' });
      }
    });

    // ───────────── disconnect ─────────────

    socket.on('disconnect', async (reason) => {
      console.log(`User disconnected: ${userId} (${reason})`);
      try {
        if (socket.convRooms.length) socket.to(socket.convRooms).emit('user_left', { user_id: userId });

        if (await presence.setOffline(userId)) {
          io.to(watchersRoom(userId)).emit('user_status', { user_id: userId, status: 'offline' });
          socket.broadcast.emit('user:offline', { userId }); // legacy event
        }
      } catch (err) {
        console.error('disconnect error:', err);
      }
    });

    // ───────────── mark online (after handlers are attached) ─────────────
    presence
      .setOnline(userId)
      .then((firstSocket) => {
        if (firstSocket) {
          io.to(watchersRoom(userId)).emit('user_status', { user_id: userId, status: 'online' });
          socket.broadcast.emit('user:online', { userId }); // legacy event
        }
      })
      .catch((err) => console.error('setOnline error:', err));
  });
};