const { json } = require('express');
const pool = require('../config/db');
const bcrypt = require('bcryptjs'); 
const ALLOWED_COLUMNS = [
    "id", "username", "email", "case_counts", "name", "role",
     "avatar", "skill", "price", "userid","status_payment","status_available","documents","payment_id","userid"
];


const INSERT_COLUMNS = [
     "username", "email", "case_counts", "name", "role","address","password",
    "created_at", "avatar", "skill", "price", "userid","status_payment","status_available","documents"
];

const ALLOWED_COLUMNS_admin = [
    "id", "username", "email","password", "role","case_counts", "name", "created_at", "avatar",
    
    "skill", "price","documents"];




const Lawyer = {
async fetchAll({ page = 1, limit = 20, skill, status_available, status_payment, onlineUserIds } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;
    const offset = (page - 1) * limit;

    // list_lawyer.userid first, then the linked user's id
    const USERID_EXPR = `COALESCE(ll.userid, u.id)`;

    // prefix with ll. because users has the same column names
    // (username, email, role, avatar, skill, price ...)
    const baseCols = ALLOWED_COLUMNS
        .filter(c => c !== 'userid')
        .map(c => `ll.${c}`)
        .join(', ');

    const FROM = `
        FROM list_lawyer ll
        LEFT JOIN users u ON u.lawyer_id = ll.id
    `;

    let query = `
        SELECT ${baseCols},
               ${USERID_EXPR} AS userid,
               u.is_online    AS is_online,
               u.last_seen    AS last_seen
        ${FROM}
    `;
    let countQuery = `SELECT COUNT(*) AS total ${FROM}`;

    const params = [];
    const conditions = [];

    if (skill && skill !== 'All') {
        conditions.push(`
            TRIM(REPLACE(REPLACE(ll.skill, '\\r', ''), '\\n', '')) LIKE ?
        `);
        params.push(`%${skill.trim()}%`);
    }

    // "Online Now": use the live socket list
    if (Array.isArray(onlineUserIds)) {
        const ids = onlineUserIds
            .map(n => parseInt(n, 10))
            .filter(n => Number.isInteger(n) && n > 0);

        if (ids.length === 0) {
            return { rows: [], total: 0, page, limit, status_payment, status_available };
        }
        conditions.push(`${USERID_EXPR} IN (${ids.map(() => '?').join(', ')})`);
        params.push(...ids);
    }

    if (status_payment) {
        conditions.push(`ll.status_payment = ?`);
        params.push(status_payment);
    }

    if (status_available) {
        conditions.push(`ll.status_available = ?`);
        params.push(status_available);
    }

    if (conditions.length > 0) {
        const whereClause = ` WHERE ${conditions.join(' AND ')}`;
        query += whereClause;
        countQuery += whereClause;
    }

    query += `
        ORDER BY ll.created_at DESC, ll.id DESC
        LIMIT ${limit} OFFSET ${offset}
    `;

    const [rows] = await pool.execute(query, params);
    const [[{ total }]] = await pool.execute(countQuery, params);

    return { rows, total, page, limit, status_payment, status_available };
},



async fetchByAdmin({ page = 1, limit = 20, skill } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;

    const offset = (page - 1) * limit;

    let query = `
        SELECT ${ALLOWED_COLUMNS_admin.join(', ')}
        FROM list_lawyer
    `;

    let countQuery = `
        SELECT COUNT(*) AS total
        FROM list_lawyer
    `;

    const params = [];

    // If skill is provided, filter by skill.
    // Otherwise, select ALL list_lawyer.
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
async findById({id}) {
    const [rows] = await pool.query('SELECT * FROM list_lawyer WHERE userid = ?', [id]);
   // console.log('rows lawyer',id, rows);
    return { rows };
   // return Number(id[0]);
},

    async create(data) {
    // Hash the password before inserting, if provided
    if (data.password) {
        data.password = await bcrypt.hash(data.password, 10);
    }

    const columns = INSERT_COLUMNS.filter(col => data[col] !== undefined);
    const values = columns.map(col => data[col]);
    const placeholders = columns.map(() => '?').join(', ');

    const [result] = await pool.execute(
        `INSERT INTO list_lawyer (${columns.join(', ')}) VALUES (${placeholders})`,
        values
    );

    console.log('Inserted lawyer with ID:', result.insertId);

    // Don't leak the (hashed) password back to the caller
    const { password, ...safeData } = data;

    return { id: result.insertId, ...safeData };
},

    async update(id, data) {
        const columns = ALLOWED_COLUMNS.filter(col => data[col] !== undefined);
        console.log('Updating lawyer with ID:', id, 'Data:', data, 'Columns:', columns);

        if (columns.length === 0) {
            throw new Error('No valid fields provided to update');
        }

        const { rows } = await Lawyer.findById({ id });
    const existing = rows[0];          // first matching row (or undefined)

    if (!existing) {
        return null;                   // nothing found
    }else {
        existing['case_counts'] = existing['case_counts'] +1;
        //console.log('Existing lawyer data:', existing);
    }

        const setClause = columns.map(col => `${col} = ?`).join(', ');
        const values = columns.map(col => data[col]);

        const [result] = await pool.execute(
            `UPDATE list_lawyer SET ${setClause} WHERE id = ?`,
            [...values, id]
        );

        if (result.affectedRows === 0) {
            return null; // no row with that id
        }

        return { id, ...data };
    },

    async delete(id) {
        const [result] = await pool.execute(
            'DELETE FROM list_lawyer WHERE id = ?',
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
        `DELETE FROM list_lawyer WHERE id IN (${placeholders})`,
        cleanIds
    );

    return {
        requested: ids.length,
        deleted: result.affectedRows
    };
}
};

module.exports = Lawyer;
