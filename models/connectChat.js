const pool = require('../config/db');
const bcrypt = require('bcryptjs'); 



const ALLOWED_COLUMNS = ["id", "user_id", "chat_id", "title", "last_message", "last_message_at", "lawyer_name", "created_at", "updated_at", "lawyer_id", "client_id","status_payment"];



const INSERT_COLUMNS = [
     "username", "email", "case_counts", "name", "role","address","password",
    "created_at", "avatar", "skill", "price", "userid","user_id","lawyer_id","documents"
];

const ALLOWED_COLUMNS_admin = [
    "id", "username", "email","password", "role",
    
    "skill", "price","documents"];




const ConnectChat = {
 async fetchAll({ page = 1, limit = 20, skill, lawyer_id, user_id } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;
    const offset = (page - 1) * limit;

    let query = `SELECT ${ALLOWED_COLUMNS.join(', ')} FROM connect_chat`;
    let countQuery = `SELECT COUNT(*) AS total FROM connect_chat`;

    const params = [];
    const conditions = [];

    if (skill && skill !== "All") {
        conditions.push(`
            TRIM(REPLACE(REPLACE(skill, '\\r', ''), '\\n', '')) LIKE ?
        `);
        params.push(`%${skill.trim()}%`);
    }

    if (user_id) {
        console.log('user_id:', user_id); // Debugging line
        conditions.push(`user_id = ?`);
        params.push(user_id);
    }

    if (lawyer_id) {
        conditions.push(`lawyer_id = ?`);
        params.push(lawyer_id);
    }

    if (conditions.length > 0) {
        const whereClause = ` WHERE ${conditions.join(' AND ')}`;
        query += whereClause;
        countQuery += whereClause;
    }

    query += `
        ORDER BY created_at DESC
        LIMIT ${limit} OFFSET ${offset}
    `;

    const [rows] = await pool.execute(query, params);
    const [[{ total }]] = await pool.execute(countQuery, params);

    return { rows, total, page, limit ,user_id, lawyer_id};
},



async fetchByAdmin({ page = 1, limit = 20, skill } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;

    const offset = (page - 1) * limit;

    let query = `
        SELECT ${ALLOWED_COLUMNS_admin.join(', ')}
        FROM connect_chat
    `;

    let countQuery = `
        SELECT COUNT(*) AS total
        FROM connect_chat
    `;

    const params = [];

    // If skill is provided, filter by skill.
    // Otherwise, select ALL connect_chat.
    if (skill && skill !== "All") {
        const skillCondition = `
            TRIM(
                REPLACE(
                    REPLACE(skill, '\\r', ''),
                    '\\n', ''
                )
            ) LIKE ?
        `;

        query += ` WHERE ${skillCondition}`;
        countQuery += ` WHERE ${skillCondition}`;

        params.push(`%${skill.trim()}%`);
    }

    query += `
        ORDER BY created_at DESC
        LIMIT ${limit} OFFSET ${offset}
    `;

    const [rows] = await pool.execute(query, params);

    const [[{ total }]] = await pool.execute(countQuery, params);

    return {
        rows,
        total,
        page,
        limit
    };
},
async findById(id) {
    const [rows] = await pool.query('SELECT * FROM connect_chat WHERE id = ?', id);
    return rows[0] || null;
   // return Number(id[0]);
},

    async create(data) {
    // Hash the password before inserting, if provided
    

    const columns = ALLOWED_COLUMNS.filter(col => data[col] !== undefined);
    const values = columns.map(col => data[col]);
    const placeholders = columns.map(() => '?').join(', ');

    const [result] = await pool.execute(
        `INSERT INTO connect_chat (${columns.join(', ')}) VALUES (${placeholders})`,
        values
    );

    console.log('Inserted lawyer with ID:', result.insertId);

    // Don't leak the (hashed) password back to the caller
    const { password, ...safeData } = data;

    return { id: result.insertId, ...safeData };
},

    async update(id, data) {
        const columns = ALLOWED_COLUMNS.filter(col => data[col] !== undefined);

        if (columns.length === 0) {
            throw new Error('No valid fields provided to update');
        }

        const setClause = columns.map(col => `${col} = ?`).join(', ');
        const values = columns.map(col => data[col]);

        const [result] = await pool.execute(
            `UPDATE connect_chat SET ${setClause} WHERE id = ?`,
            [...values, id]
        );

        if (result.affectedRows === 0) {
            return null; // no row with that id
        }

        return { id, ...data };
    },

    async delete(id) {
        const [result] = await pool.execute(
            'DELETE FROM connect_chat WHERE id = ?',
            [id]
        );
        return result.affectedRows > 0;
    },

    async deleteMany(ids) {
    if (!Array.isArray(ids) || ids.length === 0) {
        throw new Error('ids must be a non-empty array');
    }

    // Sanitize: keep only valid positive integers
    const cleanIds = ids
        .map(id => parseInt(id, 10))
        .filter(id => Number.isInteger(id) && id > 0);

    if (cleanIds.length === 0) {
        throw new Error('No valid ids provided');
    }

    const placeholders = cleanIds.map(() => '?').join(', ');

    const [result] = await pool.execute(
        `DELETE FROM connect_chat WHERE id IN (${placeholders})`,
        cleanIds
    );

    return {
        requested: ids.length,
        deleted: result.affectedRows
    };
}
};

module.exports = ConnectChat;
