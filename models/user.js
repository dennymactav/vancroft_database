const pool = require('../config/db');
const bcrypt = require('bcryptjs');

const User = {
    async fetchAllUsers() {
        const [rows] = await pool.execute('SELECT * FROM users');
        return rows;
    },

    async resetAllPresence() {
        await pool.execute('UPDATE users SET is_online = 0');
    },

    async setOnline(id) {
     const setonline=   await pool.execute('UPDATE users SET is_online = 1 WHERE id = ?', [id]);
    console.log('setOnline result:', id);
    },

    async setOffline(id) {
        await pool.execute(
            'UPDATE users SET is_online = 0, last_seen = NOW() WHERE id = ?',
            [id]
        );
    },

    async getPresence(id) {
        const [rows] = await pool.execute(
            'SELECT is_online, last_seen AS lastSeen FROM users WHERE id = ?',
            [id]
        );
        return rows[0] || null;
    },

    async findByEmail(email) {
        const [rows] = await pool.execute('SELECT * FROM users WHERE email = ?', [email]);
        console.log('email',email);
        return rows[0];
    },

    async create({ username, email, password, role, avatar = null }) {
    const hashedPassword = await bcrypt.hash(password, 10);
    console.log('Received registration data:', { username, email, password });

    const [result] = await pool.execute(
        'INSERT INTO users (username, email, password, role, avatar) VALUES (?, ?, ?, ?, ?)',
        [username, email, hashedPassword, role, avatar]
    );

    return {
        id: result.insertId,
        username,
        email,
        role,
        avatar
    };
},
    async createLawyer({ username, email, password, role, avatar = null }) {
    const hashedPassword = await bcrypt.hash(password, 10);
    console.log('Received registration data:', { username, email, password });

    const [result] = await pool.execute(
        'INSERT INTO users (username, email, password, role) VALUES (?, ?, ?, ?)',
        [username, email, password, role]
    );

    return {
        id: result.insertId,
        username,
        email,
        role,
        avatar
    };
},

    async findById(id) {
    const [rows] = await pool.execute(
        'SELECT * FROM users WHERE id = ?',
        [id]
    );
    return rows[0];
},

async update(id, { username, email, password, role,avatar }) {
    // Build query dynamically so we only touch fields that were actually passed
    const fields = [];
    const values = [];

    if (username !== undefined) {
        fields.push('username = ?');
        values.push(username);
    }
    if (email !== undefined) {
        fields.push('email = ?');
        values.push(email);
    }
    if (avatar !== undefined) {
        fields.push('avatar = ?');
        values.push(avatar);
    }
    if (password !== undefined) {
        const hashedPassword = await bcrypt.hash(password, 10);
        fields.push('password = ?');
        values.push(hashedPassword);
    }
    if (role !== undefined) {
        fields.push('role = ?');
        values.push(role);
    }

    if (fields.length === 0) {
        return null; // nothing to update
    }

    values.push(id);

    await pool.execute(
        `UPDATE users SET ${fields.join(', ')} WHERE id = ?`,
        values
    );

    return this.findById(id);
},
    async comparePassword(password, email) {
        const user = await this.findByEmail(email);
        if (!user) return false;
         const isMatch = await bcrypt.compare(password, user.password);
        return isMatch ? user : false; 
    }
};

module.exports = User;