// ── Token Service ────────────────────────────────────────────────────
// Centralised JWT helpers for access + refresh token management.
// Refresh tokens are stored in the `refresh_tokens` table so they can
// be individually revoked (logout, password change, etc.).

const jwt = require('jsonwebtoken');
const crypto = require('crypto');
const pool = require('../config/db');

// ── Secrets & expiry ────────────────────────────────────────────────
const ACCESS_SECRET  = process.env.JWT_SECRET  || process.env.JWT;
const REFRESH_SECRET = process.env.JWT_REFRESH_SECRET || crypto.randomBytes(64).toString('hex');
const ACCESS_EXPIRY  = process.env.ACCESS_TOKEN_EXPIRY  || '15m';
const REFRESH_EXPIRY = process.env.REFRESH_TOKEN_EXPIRY || '7d';

// ── Generate tokens ─────────────────────────────────────────────────

/**
 * Creates a short-lived access token.
 * @param {{ id: number, email?: string, role?: string }} payload
 */
function generateAccessToken(payload) {
    return jwt.sign(
        { id: payload.id, email: payload.email, role: payload.role,lawyer_id:payload.lawyer_id },
        ACCESS_SECRET,
        { expiresIn: ACCESS_EXPIRY }
    );
}

/**
 * Creates a long-lived refresh token AND persists it in the database.
 * @param {{ id: number }} user
 * @returns {Promise<string>} signed refresh token
 */
async function generateRefreshToken(user) {
    const token = jwt.sign(
        { id: user.id, type: 'refresh' },
        REFRESH_SECRET,
        { expiresIn: REFRESH_EXPIRY }
    );

    // Calculate the absolute expiry date for the DB row
    const decoded = jwt.decode(token);
    const expiresAt = new Date(decoded.exp * 1000);

    // Store in DB (allows per-token revocation)
    await pool.execute(
        `INSERT INTO refresh_tokens (user_id, token, expires_at)
         VALUES (?, ?, ?)`,
        [user.id, token, expiresAt]
    );

    return token;
}

/**
 * Generates both tokens in one call. Used by login / register.
 */
async function generateTokenPair(user) {
    const access_token  = generateAccessToken(user);
    const refresh_token = await generateRefreshToken(user);
    return { access_token, refresh_token };
}

// ── Verify tokens ───────────────────────────────────────────────────

function verifyAccessToken(token) {
    return jwt.verify(token, ACCESS_SECRET);
}

function verifyRefreshToken(token) {
    return jwt.verify(token, REFRESH_SECRET);
}

// ── Refresh flow ────────────────────────────────────────────────────

/**
 * Validates a refresh token, issues a new access token (and optionally
 * rotates the refresh token), and returns the new pair.
 *
 * Token rotation: old refresh token is revoked and a fresh one issued.
 * This limits the damage if a refresh token is ever stolen.
 */
async function refreshAccessToken(oldRefreshToken) {
    // 1. Verify signature + expiry
    const decoded = verifyRefreshToken(oldRefreshToken);

    // 2. Check the token still exists in the DB (not revoked)
    const [rows] = await pool.execute(
        `SELECT * FROM refresh_tokens
         WHERE token = ? AND user_id = ? AND revoked = 0 AND expires_at > NOW()`,
        [oldRefreshToken, decoded.id]
    );

    if (rows.length === 0) {
        throw new Error('Refresh token is invalid or has been revoked');
    }

    // 3. Revoke the old refresh token (rotation)
    await pool.execute(
        `UPDATE refresh_tokens SET revoked = 1 WHERE token = ?`,
        [oldRefreshToken]
    );

    // 4. Fetch user to get fresh role / email
    const [userRows] = await pool.execute(
        'SELECT id, email, role FROM users WHERE id = ?',
        [decoded.id]
    );

    if (userRows.length === 0) {
        throw new Error('User no longer exists');
    }

    const user = userRows[0];

    // 5. Issue new pair
    return generateTokenPair(user);
}

// ── Revocation helpers ──────────────────────────────────────────────

/** Revoke a single refresh token (logout). */
async function revokeRefreshToken(token) {
    await pool.execute(
        'UPDATE refresh_tokens SET revoked = 1 WHERE token = ?',
        [token]
    );
}

/** Revoke ALL refresh tokens for a user (password change, compromised). */
async function revokeAllUserTokens(userId) {
    await pool.execute(
        'UPDATE refresh_tokens SET revoked = 1 WHERE user_id = ?',
        [userId]
    );
}

/** Cleanup: delete expired tokens (run periodically via cron / scheduled job). */
async function purgeExpiredTokens() {
    await pool.execute(
        'DELETE FROM refresh_tokens WHERE expires_at < NOW() OR revoked = 1'
    );
}

module.exports = {
    generateAccessToken,
    generateRefreshToken,
    generateTokenPair,
    verifyAccessToken,
    verifyRefreshToken,
    refreshAccessToken,
    revokeRefreshToken,
    revokeAllUserTokens,
    purgeExpiredTokens,
};
