const pool = require('../config/db');

const ALLOWED_COLUMNS = [`id`, `client_code`, `first_name`, `last_name`, `full_name`, `gender`, `date_of_birth`, `email`, `phone`, `address`, `city`, `state`, `postal_code`, `country`, `notes`, `status`, `created_at`, `updated_at`, `lawyer_code`];

const ALLOWED_COLUMNS_admin = [
   `id`, `client_code`, `first_name`, `last_name`, `full_name`, `gender`, `date_of_birth`, `email`, `phone`, `address`, `city`, `state`, `postal_code`, `country`, `emergency_contact_name`, `emergency_contact_phone`, `emergency_contact_relationship`, `notes`, `status`];




const clients = {
 async fetchAll({ page = 1, limit = 20, client_code, first_name, last_name, full_name, gender, date_of_birth, email, phone, address, city, state, postal_code, country, notes, status, created_at, updated_at, lawyer_code} = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;
    const offset = (page - 1) * limit;

    let query = `SELECT ${ALLOWED_COLUMNS.join(', ')} FROM clients`;
    let countQuery = `SELECT COUNT(*) AS total FROM clients`;

    const params = [];
    const conditions = [];

    if (client_code) {
        conditions.push(`client_code = ?`);
        params.push(client_code);
    }

    if (lawyer_code) {
        conditions.push(`lawyer_code = ?`);
        params.push(lawyer_code);
    }

    // if (skill && skill !== "All") {
    //     conditions.push(`
    //         TRIM(REPLACE(REPLACE(skill, '\\r', ''), '\\n', '')) LIKE ?
    //     `);
    //     params.push(`%${skill.trim()}%`);
    // }

    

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
  
    return { rows, total, page, limit };
},



async fetchByAdmin({ page = 1, limit = 20, skill } = {}) {
    page = parseInt(page, 10) || 1;
    limit = parseInt(limit, 10) || 20;

    const offset = (page - 1) * limit;

    let query = `
        SELECT ${ALLOWED_COLUMNS_admin.join(', ')}
        FROM clients
    `;

    let countQuery = `
        SELECT COUNT(*) AS total
        FROM clients
    `;

    const params = [];

    // If skill is provided, filter by skill.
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
    const [rows] = await pool.query('SELECT * FROM clients WHERE id = ?', id);
    return rows[0] || null;
   // return Number(id[0]);
},

    async create(data) {
        const columns = ALLOWED_COLUMNS.filter(col => data[col] !== undefined);
        const values = columns.map(col => data[col]);
        const placeholders = columns.map(() => '?').join(', ');

        const [result] = await pool.execute(
            `INSERT INTO clients (${columns.join(', ')}) VALUES (${placeholders})`,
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
            `UPDATE clients SET ${setClause} WHERE id = ?`,
            [...values, id]
        );

        if (result.affectedRows === 0) {
            return null; // no row with that id
        }

        return { id, ...data };
    },

    async delete(id) {
        const [result] = await pool.execute(
            'DELETE FROM clients WHERE id = ?',
            [id]
        );
        return result.affectedRows > 0;
    }
};

module.exports = clients;
