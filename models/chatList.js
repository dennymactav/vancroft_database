const pool = require('../config/db');


const ALLOWED_COLUMNS = ["id", "user_id", "chat_id", "title", "last_message", "last_message_at","lawyer_user_id" ,"created_at", "updated_at", "lawyer_id", "client_id","lawyer_name", "client_name"];

const ChatList = {
    async fetchAll({ page = 1, limit = 20, status, priority } = {}) {
        page = parseInt(page, 10) || 1;
        limit = parseInt(limit, 10) || 20;
        const offset = (page - 1) * limit;

        const conditions = [];
        const params = [];

        if (status) {
            conditions.push('status = ?');
            params.push(status);
        }
        if (priority) {
            conditions.push('priority = ?');
            params.push(priority);
        }

        const whereClause = conditions.length ? `WHERE ${conditions.join(' AND ')}` : '';

        const query = `
            SELECT ${ALLOWED_COLUMNS.join(', ')}
            FROM chat_list
            ${whereClause}
            ORDER BY created_at DESC
            LIMIT ? OFFSET ?
        `;

        const [rows] = await pool.execute(query, [...params, limit, offset]);

        const countQuery = `SELECT COUNT(*) as total FROM chat_list ${whereClause}`;
        const [[{ total }]] = await pool.execute(countQuery, params);

        return { rows, total, page, limit };
    },

    async findById(id) {
        const [rows] = await pool.execute(
            'SELECT * FROM chat_list WHERE id = ? LIMIT 1',
            [id]
        );
        return rows[0] || null;
    },

    // Look up an existing thread for this lawyer/client pair
    async findByLawyerAndClient(lawyer_id, clientId) {
        const [rows] = await pool.execute(
            'SELECT * FROM chat_list WHERE lawyer_id = ? AND client_id = ? LIMIT 1',
            [lawyer_id, clientId]
        );
        return rows[0] || null;
    },

    // Upsert: if a row already exists for this lawyer_id + client_id, update it
    // (last_message / last_message_at etc.) instead of inserting a duplicate thread.
   async create(data) {
    const { lawyer_id, client_id } = data;

    if (lawyer_id !== undefined && client_id !== undefined) {
        const existing = await ChatList.findByLawyerAndClient(lawyer_id, client_id);
        if (existing) {
            const updated = await ChatList.update(existing.id, data);
            return updated || existing;
        }
    }

    const pattern = ALLOWED_COLUMNS
        .filter(col => data[col] !== undefined)
        .map(col => [col, data[col]]);

    const columns = pattern.map(([col]) => col);
    const values = pattern.map(([, value]) => value);
    const placeholders = columns.map(() => '?').join(', ');

    const [result] = await pool.execute(
        `INSERT INTO chat_list (${columns.join(', ')}) VALUES (${placeholders})`,
        values
    );

    return ChatList.findById(result.insertId);
},

    async update(id, data) {
    // Build an array of [column, value] pairs instead of two parallel arrays.
    // Keeps the mapping between "what column" and "what value" explicit,
    // and makes it easy to inject raw SQL fragments per-column later if needed.
    const pattern = ALLOWED_COLUMNS
        .filter(col => col !== 'id' && data[col] !== undefined)
        .map(col => [col, data[col]]);

    if (pattern.length === 0) {
        throw new Error('No valid fields provided to update');
    }

    const setClause = pattern.map(([col]) => `${col} = ?`).join(', ');
    const values = pattern.map(([, value]) => value);

    const [result] = await pool.execute(
        `UPDATE chat_list SET ${setClause} WHERE id = ?`,
        [...values, id]
    );

    if (result.affectedRows === 0) {
        return null; // no row with that id
    }

    return ChatList.findById(id);
},

    async delete(id) {
        const [result] = await pool.execute(
            'DELETE FROM chat_list WHERE id = ?',
            [id]
        );
        return result.affectedRows > 0;
    }
};

module.exports = ChatList;
