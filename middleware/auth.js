// ── Authentication Middleware ─────────────────────────────────────────
// Verifies the JWT access token from the Authorization header.
// Sets req.user with the decoded payload (id, email, role).

const { verifyAccessToken } = require('../utils/tokenService');
const User = require('../models/user');

/**
 * protect – require a valid access token.
 * Extracts "Bearer <token>" from the Authorization header,
 * verifies it, and attaches the full user record to req.user.
 */
const protect = async (req, res, next) => {
    try {
        let token;

        if (
            req.headers.authorization &&
            req.headers.authorization.startsWith('Bearer')
        ) {
            token = req.headers.authorization.split(' ')[1];
        }

        if (!token) {
            return res.status(401).json({
                success: false,
                message: 'Not authorized – no token provided',
            });
        }

        // Verify signature + expiry
        const decoded = verifyAccessToken(token);

        // Attach user to request
        const user = await User.findById(decoded.id);

        if (!user) {
            return res.status(401).json({
                success: false,
                message: 'User belonging to this token no longer exists',
            });
        }

        req.user = user;
        next();
    } catch (error) {
        // jwt.verify throws on expired / malformed tokens
        const message =
            error.name === 'TokenExpiredError'
                ? 'Token expired'
                : 'Not authorized – invalid token';

        return res.status(401).json({
            success: false,
            message,
        });
    }
};

/**
 * restrictTo – role-based access control.
 * Usage:  router.get('/admin', protect, restrictTo('admin'), handler)
 */
const restrictTo = (...roles) => {
    return (req, res, next) => {
        if (!roles.includes(req.user.role)) {
            return res.status(403).json({
                success: false,
                message: 'You do not have permission to perform this action',
            });
        }
        next();
    };
};

module.exports = { protect, restrictTo };