const pool = require('../config/db');
const ALLOWED_COLUMNS = ['id', 'user_id', 'subject', 'description', 'assigned_to', 'client_name', 'contact_email', 'contact_phone', 'requested_date', 'requested_time', 'case_name', 'created_at', 'updated_at', 'client_id', 'lawyer_name', 'avatar', 'lawyer_id','status','total_cost','lawyer_price'];

// Columns from concierge_requests, prefixed with the "c" alias
const REQUEST_SELECT = ALLOWED_COLUMNS.map(col => `c.${col}`).join(', ');

// Columns from users (no password), aliased to avoid name collisions
// (still used by fetchAllClient)
const USER_SELECT = `
    u.username     AS lawyer_username,
    u.email        AS lawyer_email,
    u.name         AS lawyer_user_name,
    u.role         AS lawyer_role,
    u.case_counts  AS lawyer_case_counts,
    u.avatar       AS lawyer_avatar,
    u.skill        AS lawyer_skill,
    u.price        AS lawyer_price,
    u.is_online    AS lawyer_is_online,
    u.last_seen    AS lawyer_last_seen,
    u.created_at   AS lawyer_created_at
`;

// Columns from list_lawyer (password intentionally NOT selected),
// aliased with a "lawyer_" prefix to avoid collisions with concierge_requests
const LAWYER_SELECT = `
    l.id               AS lawyer_table_id,
    l.username         AS lawyer_username,
    l.email            AS lawyer_email,
    l.case_counts      AS lawyer_case_counts,
    l.name             AS lawyer_user_name,
    l.role             AS lawyer_role,
    l.created_at       AS lawyer_created_at,
    l.avatar           AS lawyer_avatar,
    l.skill            AS lawyer_skill,
    l.price            AS price,
    l.userid           AS lawyer_userid,
    l.status_payment   AS lawyer_status_payment,
    l.address          AS lawyer_address,
    l.status_available AS lawyer_status_available,
    l.documents        AS lawyer_documents,
    l.\`start\`          AS lawyer_start,
    l.join_date        AS lawyer_join_date,
    l.university       AS lawyer_university,
    l.isOnline         AS lawyer_is_online,
    l.isPicked         AS lawyer_is_picked,
    l.payment_id       AS payment_id
`;

const Concierge = {
   async fetchAll({ page = 1, limit = 20, description, lawyer_id, client_id } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;
    const offset = (page - 1) * limit;

    // NOTE: adjust the ON clause if concierge_requests.lawyer_id points to
    // list_lawyer.userid instead of list_lawyer.id
    let query = `
            SELECT ${REQUEST_SELECT}, ${LAWYER_SELECT}
            FROM concierge_requests c
            LEFT JOIN list_lawyer l ON l.id = c.lawyer_id
        `;
    // alias "c" so the shared WHERE conditions work for both queries
    let countQuery = `SELECT COUNT(*) AS total FROM concierge_requests c`;

    const params = [];
    const conditions = [];

    // All columns are prefixed with "c." because both tables have
    // created_at / avatar etc., which would be ambiguous after the join.
    if (description && description !== "All") {
        conditions.push(`
            TRIM(REPLACE(REPLACE(c.description, '\\r', ''), '\\n', '')) LIKE ?
        `);
        params.push(`%${description.trim()}%`);
    }
    if (client_id && client_id !== "All") {
        conditions.push(`c.client_id = ?`);
        params.push(client_id);
    }
    if (lawyer_id && lawyer_id !== "All") {
        conditions.push(`c.lawyer_id = ?`);
        params.push(lawyer_id);
    }

    if (conditions.length > 0) {
        const whereClause = ` WHERE ${conditions.join(' AND ')}`;
        query += whereClause;
        countQuery += whereClause;
    }

    query += `
        ORDER BY c.created_at DESC
        LIMIT ${limit} OFFSET ${offset}
    `;

    const [rows] = await pool.execute(query, params);
    const [[{ total }]] = await pool.execute(countQuery, params);

    console.log('rows' ,JSON.stringify(rows));

    return { rows, total, page, limit };
},
   async fetchAllClient({ page = 1, limit = 20, description,lawyer_id  } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;
    const offset = (page - 1) * limit;

   let query = `
            SELECT ${REQUEST_SELECT}, ${USER_SELECT}
            FROM concierge_requests c
            LEFT JOIN users u ON u.lawyer_id = c.lawyer_id
        `;
    let countQuery = `SELECT COUNT(*) AS total FROM concierge_requests`;

    const params = [];
    const conditions = [];

    if (description && description !== "All") {
        conditions.push(`
            TRIM(REPLACE(REPLACE(description, '\\r', ''), '\\n', '')) LIKE ?
        `);
        params.push(`%${description.trim()}%`);
    }
    if(lawyer_id && lawyer_id !== "All") {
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

    console.log('rows' ,JSON.stringify(rows));

    return { rows, total, page, limit };
},


    async findById(id) {
        const [rows] = await pool.execute(
            'SELECT * FROM concierge_requests WHERE id = ? LIMIT 1',
            [id]
        );
        return rows[0] || null;
    },
    async findByData({lawyer_id, client_id } = {}) {
        const [rows] = await pool.execute(
            'SELECT * FROM concierge_requests WHERE lawyer_id = ? AND client_id = ? LIMIT 1',
            [lawyer_id, client_id]
        );
        console.log('findByData result:', JSON.stringify(rows));
        return rows[0] || null;
    },
    

    async create(data) {
        const columns = ALLOWED_COLUMNS.filter(col => data[col] !== undefined);
        const values = columns.map(col => data[col]);
        const placeholders = columns.map(() => '?').join(', ');

        const [result] = await pool.execute(
            `INSERT INTO concierge_requests (${columns.join(', ')}) VALUES (${placeholders})`,
            values
        );

        return { id: result.insertId, ...data };
    },

   async update(id, data) {
    // Never let the client control updated_at; the server sets it below
    const columns = ALLOWED_COLUMNS.filter(
        col => col !== 'updated_at' && data[col] !== undefined
    );

    if (columns.length === 0) {
        throw new Error('No valid fields provided to update');
    }

    const setClause = [...columns.map(col => `${col} = ?`), 'updated_at = NOW()'].join(', ');
    const values = columns.map(col => data[col] ?? null);

    const [result] = await pool.execute(
        `UPDATE concierge_requests SET ${setClause} WHERE id = ?`,
        [...values, id]
    );

    if (result.affectedRows === 0) {
        return null; // no row with that id
    }

    return { id, ...data };
}, async delete(id) {
        const [result] = await pool.execute(
            'DELETE FROM concierge_requests WHERE id = ?',
            [id]
        );
        return result.affectedRows > 0;
    }
};

module.exports = Concierge;