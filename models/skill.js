const pool = require('../config/db');

const ALLOWED_COLUMNS = [`id`, `skill`, `limitPrice`, `year`];

const ALLOWED_COLUMNS_admin = [`id`, `skill`, `limitPrice`, `year`];




const Skill = {
 async fetchAll({ page = 1, limit = 20, skill, year } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;
    const offset = (page - 1) * limit;

    let query = `SELECT ${ALLOWED_COLUMNS.join(', ')} FROM list_skill`;
    let countQuery = `SELECT COUNT(*) AS total FROM list_skill`;

    const params = [];
    const conditions = [];

    if (skill && skill !== "All") {
        conditions.push(`
            TRIM(REPLACE(REPLACE(skill, '\\r', ''), '\\n', '')) LIKE ?
        `);
        params.push(`%${skill.trim()}%`);
    }

    if (skill) {
        conditions.push(`status_payment = ?`);
        params.push(status_payment);
    }


    if (conditions.length > 0) {
        const whereClause = ` WHERE ${conditions.join(' AND ')}`;
        query += whereClause;
        countQuery += whereClause;
    }

    query += `
        ORDER BY id DESC
        LIMIT ${limit} OFFSET ${offset}
    `;

    const [rows] = await pool.execute(query, params);
    const [[{ total }]] = await pool.execute(countQuery, params);

    return { rows, total, page, limit };
},



async fetchByAdmin({ page = 1, limit = 20, list_skill } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;

    const offset = (page - 1) * limit;

    let query = `
        SELECT ${ALLOWED_COLUMNS_admin.join(', ')}
        FROM list_skill
    `;

    let countQuery = `
        SELECT COUNT(*) AS total
        FROM list_skill
    `;

    const params = [];

    // If list_skill is provided, filter by list_skill.
    // Otherwise, select ALL list_skill.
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
        ORDER BY id DESC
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
    const [rows] = await pool.query('SELECT * FROM list_skill WHERE id = ?', id);
    return rows[0] || null;
   // return Number(id[0]);
},

    async create(data) {
        const columns = ALLOWED_COLUMNS.filter(col => data[col] !== undefined);
        const values = columns.map(col => data[col]);
        const placeholders = columns.map(() => '?').join(', ');

        const [result] = await pool.execute(
            `INSERT INTO list_skill (${columns.join(', ')}) VALUES (${placeholders})`,
            values
        );

        return { id: result.insertId, ...data };
    },

    async update(id, data) {
        const columns = ALLOWED_COLUMNS.filter(col => data[col] !== undefined);

        if (columns.length === 0) {
            throw new Error('No valid fields provided to update');
        }

        const setClause = columns.map(col => `${col} = ?`).join(', ');
        const values = columns.map(col => data[col]);

        const [result] = await pool.execute(
            `UPDATE list_skill SET ${setClause} WHERE id = ?`,
            [...values, id]
        );

        if (result.affectedRows === 0) {
            return null; // no row with that id
        }

        return { id, ...data };
    },

    async delete(id) {
        const [result] = await pool.execute(
            'DELETE FROM list_skill WHERE id = ?',
            [id]
        );
        return result.affectedRows > 0;
    },
    async deleteMany(ids) {
    if (!Array.isArray(ids) || ids.length === 0) {
        throw new Error('ids must be a non-empty array');
    }

    // Normalize: numbers only, no duplicates
    const cleanIds = [...new Set(ids.map(Number))].filter(Number.isInteger);

    if (cleanIds.length === 0) {
        throw new Error('No valid ids provided');
    }

    const placeholders = cleanIds.map(() => '?').join(', ');

    const [result] = await pool.execute(
        `DELETE FROM list_skill WHERE id IN (${placeholders})`,
        cleanIds
    );

    return result.affectedRows; // number of rows actually deleted
}
};

module.exports = Skill;
