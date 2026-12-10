const pool = require('../config/db');
const bcrypt = require('bcryptjs');

const Assign = {
    async fetchAllassignRef_table() {
        const [rows] = await pool.execute(`SELECT JSON_ARRAYAGG(
    JSON_OBJECT(
        'id', u.id,
        'username', u.username,
        'role', u.role,
        'reports', reports
    )
) AS result
FROM (
    SELECT
        u.id,
        u.username,
        u.role,
        JSON_ARRAYAGG(
            JSON_OBJECT(
                'id', a.id,
                'report_date', a.report_date,
                'report_period', a.report_period,
                'private_intelligence_reports', a.private_intelligence_reports,
                'status', a.status,
                'userid', a.userid,
                'department', a.department,
                'created_at', a.created_at,
                'updated_at', a.updated_at,
                'schedule', a.schedule,
                'location', a.location,
                'client', a.client
            )
        ) AS reports
    FROM users u
    LEFT JOIN assign_table a
        ON u.id = a.userid
    GROUP BY u.id, u.username, u.role
) u;`);
        return rows;
    },

    async findById(id) {
        // Use LIMIT 1 for predictable/cheap single-row lookups.
        // Note: best performance comes from an INDEX/PRIMARY KEY on assign_table(id).
        const [rows] = await pool.execute(
            'SELECT * FROM assign_table WHERE id = ? LIMIT 1',
            [id]
        );
        return rows[0];
    },
    /*
     request_type: "",
        subject: "",
        description: "",
        priority: "medium",
        status: "pending",
        assigned_to: "",
        contact_name: "",
        contact_email: "",
        contact_phone: "",
        requested_date: "",
        requested_time: "",
        notes: "",
    */

    async create({ request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes }) {
        const [result] = await pool.execute(
            'INSERT INTO assign_table (request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
            [request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes]
        );

        return {
            request_type,
            subject,
            description,
            priority,
            status,
            assigned_to,
            contact_name,
            contact_email,
            contact_phone,
            requested_date,
            requested_time,
            notes
        };
    },
    async update(id, { request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes }) {
        const [result] = await pool.execute(
            'UPDATE assign_table SET request_type = ?, subject = ?, description = ?, priority = ?, status = ?, assigned_to = ?, contact_name = ?, contact_email = ?, contact_phone = ?, requested_date = ?, requested_time = ?, notes = ? WHERE id = ?',
            [request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes, id]
        );

        return {
            id,
            request_type,
            subject,
            description,
            priority,
            status,
            assigned_to,
            contact_name,
            contact_email,
            contact_phone,
            requested_date,
            requested_time,
            notes
        };
    }
};

module.exports = Assign;