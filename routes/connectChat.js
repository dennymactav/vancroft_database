const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const ConnectChat = require('../models/connectChat');
const upload = require('../middleware/upload');
const fs = require('fs');
const path = require('path');

const fetchAllConnect = async (req, res) => {
    try {
        const { id, user_id, chat_id, title, last_message, last_message_at, unread_count, created_at, updated_at, lawyer_id, client_id } = req.body; // was req.query
        const data = await ConnectChat.fetchAll(req.body);
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}

const fetchAdminConnectChat = async (req, res) => {
    try {
        const { page, limit, skill } = req.body; // was req.query
        const data = await ConnectChat.fetchByAdmin({ page, limit, skill });
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}



// INSERT with multiple document upload
const { baseUploadDir, tempUploadDir } = upload;

const insertConnectChat = async (req, res) => {
    try {
        const { id, user_id, chat_id, title, last_message, last_message_at, unread_count, created_at, updated_at, lawyer_id, client_id, makan
} = req.body;

        // 1. Create ConnectChat first
        // Sequelize will generate the auto-increment ID
        const create = await ConnectChat.create(req.body);

        const ConnectChatId = create.id;

        // 2. Create folder using generated ID
        const ConnectChatDir = path.join(
            baseUploadDir,
            String(ConnectChatId)
        );

        fs.mkdirSync(ConnectChatDir, { recursive: true });

        // 3. Move uploaded files from _temp to /{id}
        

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
const updateConnectChat = async (req, res) => {
    try {
        const { id, ...data } = req.body; // id + fields to update come in the body

        if (!id) {
            return res.status(400).json({ error: 'ConnectChat id is required' });
        }

        const existing = await ConnectChat.findById(id);
         console.log("🔎 findById result:", Number(id[0])); 
        if (!existing) {
            return res.status(404).json({ error: 'ConnectChat not found' });
        }

        // handle newly uploaded files (multer)
        if (req.files && req.files.length > 0) {
            const newFilePaths = req.files.map(
                file => `/uploads/ConnectChat-documents/${id}/${file.filename}`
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

        const updated = await ConnectChat.update(id, data);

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

async function batchDeleteConnectChats(req, res) {
    try {
        const { ids } = req.body;
        const result = await ConnectChat.deleteMany(ids);
        res.json({ success: true, ...result });
    } catch (err) {
        res.status(400).json({ success: false, message: err.message });
    }
}

router.post('/', fetchAllConnect);
router.post('/Byadmin', fetchAdminConnectChat);

router.post('/create', authController.register);
// router.post('/insert', upload.array('documents', 10), insertConnectChat);

// router.put('/update_ConnectChat', upload.array('documents', 100), updateConnectChat);

// Option A: userId comes from the URL, e.g. POST /ConnectChat/insert/123
router.post('/insert', upload.array('documents', 20), insertConnectChat);


// Option B: userId comes from an auth middleware attaching req.user
// router.post('/insert', authMiddleware, upload.array('documents', 10), (req, res) => { ... });

router.put('/update_ConnectChat/:id', upload.array('documents', 10), updateConnectChat);


module.exports = router;

