const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const payment = require('../models/payment');
const upload = require('../middleware/upload');
const fs = require('fs');
const path = require('path');

const fetchAllpayment = async (req, res) => {
    try {
        const { page, limit, payment_code, first_name, last_name, full_name, gender, date_of_birth, email, phone, address, city, state, postal_code, country, notes, status, created_at, updated_at, lawyer_code } = req.body; // was req.query
        const data = await payment.fetchAll(req.body);
             console.log('data payment ',data);
   
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}



// INSERT with multiple document upload
const fetchAdminpayment = async (req, res) => {
    try {
        const { page, limit, skill } = req.body; // was req.query
        const data = await payment.fetchByAdmin({ page, limit, skill });
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}
const fetchById = async (req, res) => {
    try {
        const { payment_id } = req.body;
         console.log('req.body:', req.body);
        const data = await payment.findById(payment_id);
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}

const { baseUploadDir, tempUploadDir } = upload;

const insertpayment = async (req, res) => {
    try {
        const {  ...data } = req.body;
        console.log('Received payment data:', data);

        // 1. Create payment first
        // Sequelize will generate the auto-increment ID
        const create = await payment.create(data);

        const paymentId = create.id;

      
        res.json(create);

    } catch (error) {
        console.error(error);

        res.status(500).json({
            error: error.message
        });
    }}


// field name "documents", max 10 files


// UPDATE
// UPDATE with multiple document upload
const updatepayment = async (req, res) => {
    try {
        const { id, ...data } = req.body; // id + fields to update come in the body

        if (!id) {
            return res.status(400).json({ error: 'payment id is required' });
        }

        const existing = await payment.findById(id);
         console.log("🔎 findById result:", Number(id[0])); 
        if (!existing) {
            return res.status(404).json({ error: 'payment not found' });
        }

        // handle newly uploaded files (multer)
        if (req.files && req.files.length > 0) {
            const newFilePaths = req.files.map(
                file => `/uploads/payment-documents/${id}/${file.filename}`
            );

            // merge with existing documents instead of overwriting them
            let existingDocs = [];
            if (existing.documents) {
                try {
                    existingDocs = typeof existing.documents === 'string'
                        ? JSON.parse(existing.documents)
                        : existing.documents;
                } catch (e) {
                    existingDocs = [];
                }
            }

            data.documents = JSON.stringify([...existingDocs, ...newFilePaths]);
        }

        const updated = await payment.update(id, data);

        if (!updated) {
            return res.status(400).json({ error: 'No valid fields provided to update' });
        }

        res.json(updated);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}

async function batchDeletepayments(req, res) {
    try {
        const { ids } = req.body;
        const result = await payment.deleteMany(ids);
        res.json({ success: true, ...result });
    } catch (err) {
        res.status(400).json({ success: false, message: err.message });
    }
}

router.post('/', fetchAllpayment);
router.post('/ById', fetchById);

// router.post('/insert', upload.array('documents', 10), insertpayment);

// router.put('/update_payment', upload.array('documents', 100), updatepayment);

// Option A: userId comes from the URL, e.g. POST /payment/insert/123
router.post('/insert', insertpayment);


// Option B: userId comes from an auth middleware attaching req.user
// router.post('/insert', authMiddleware, upload.array('documents', 10), (req, res) => { ... });

router.put('/update_payment/:id', upload.array('documents', 10), updatepayment);


// after payment is verified and the new request_time is saved

module.exports = router;

