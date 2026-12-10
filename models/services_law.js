const pool = require('../config/db');
const bcrypt = require('bcryptjs');

const service_law = {
    async fetchAllservice_law() {
        const [rows] = await pool.execute('SELECT * FROM service_law');
        return rows;
    },

    async findById(id) {
        const [rows] = await pool.execute('SELECT * FROM service_law WHERE id = ?', [id]);
        console.log('id',id);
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
            'INSERT INTO service_law (request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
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
            'UPDATE service_law SET request_type = ?, subject = ?, description = ?, priority = ?, status = ?, assigned_to = ?, contact_name = ?, contact_email = ?, contact_phone = ?, requested_date = ?, requested_time = ?, notes = ? WHERE id = ?',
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

module.exports = service_law;