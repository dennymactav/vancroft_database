// ── Migration: Create refresh_tokens table ───────────────────────────
// Run this once:  node migrations/create_refresh_tokens.js
//
// This table stores issued refresh tokens so they can be individually
// revoked (logout, password change, suspicious activity, etc.).

require('dotenv').config();
const pool = require('../config/db');

const CREATE_TABLE_SQL = `
CREATE TABLE IF NOT EXISTS refresh_tokens (
    id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id     INT UNSIGNED     NOT NULL,
    token       TEXT             NOT NULL,
    revoked     TINYINT(1)       NOT NULL DEFAULT 0,
    expires_at  DATETIME         NOT NULL,
    created_at  DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_user_id   (user_id),
    INDEX idx_revoked   (revoked),
    INDEX idx_expires   (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
`;

async function migrate() {
    try {
        console.log('Creating refresh_tokens table...');
        await pool.execute(CREATE_TABLE_SQL);
        console.log('✅ refresh_tokens table created successfully.');
        process.exit(0);
    } catch (error) {
        console.error('❌ Migration failed:', error.message);
        process.exit(1);
    }
}

migrate();
