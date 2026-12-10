const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const Client = require('../models/client');
const upload = require('../middleware/upload');
const fs = require('fs');
const path = require('path');

const fetchAllClient = async (req, res) => {
    try {
        const { page, limit, client_code, first_name, last_name, full_name, gender, date_of_birth, email, phone, address, city, state, postal_code, country, notes, status, created_at, updated_at, lawyer_code } = req.body; // was req.query
        const data = await Client.fetchAll(req.body);
             console.log('data client ',data);
   
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}



// INSERT with multiple document upload
const fetchAdminClient = async (req, res) => {
    try {
        const { page, limit, skill } = req.body; // was req.query
        const data = await Client.fetchByAdmin({ page, limit, skill });
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}
const fetchById = async (req, res) => {
    try {
        const { id } = req.body;
        const data = await Client.findById(req.body);
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}

const { baseUploadDir, tempUploadDir } = upload;

const insertClient = async (req, res) => {
    try {
        const { id, client_code, first_name, last_name, full_name, gender, date_of_birth, email, phone, address, case_note , state, postal_code, country, notes, status, created_at, updated_at, lawyer_code, avatar, userid} = req.body;

        // 1. Create Client first
        // Sequelize will generate the auto-increment ID
        const create = await Client.create(req.body);

        const ClientId = create.id;

        // 2. Create folder using generated ID
        const ClientDir = path.join(
            baseUploadDir,
            String(ClientId)
        );

        fs.mkdirSync(ClientDir, { recursive: true });

        // 3. Move uploaded files from _temp to /{id}
        if (req.files && req.files.length > 0) {
            const newFilePaths = [];

            for (const file of req.files) {
                const oldPath = file.path;

                const newPath = path.join(
                    ClientDir,
                    file.filename
                );

                fs.renameSync(oldPath, newPath);

                newFilePaths.push(
                    `/uploads/Client-documents/${ClientId}/${file.filename}`
                );
            }

            // 4. Save paths into database
            create.documents = JSON.stringify(newFilePaths);
            const documents = JSON.stringify(newFilePaths);
            await Client.update(ClientId, {'documents': documents});
                
            


            await create;
        }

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
const updateClient = async (req, res) => {
    try {
        const { id, ...data } = req.body; // id + fields to update come in the body

        if (!id) {
            return res.status(400).json({ error: 'Client id is required' });
        }

        const existing = await Client.findById(id);
         console.log("🔎 findById result:", Number(id[0])); 
        if (!existing) {
            return res.status(404).json({ error: 'Client not found' });
        }

        // handle newly uploaded files (multer)
        if (req.files && req.files.length > 0) {
            const newFilePaths = req.files.map(
                file => `/uploads/Client-documents/${id}/${file.filename}`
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

        const updated = await Client.update(id, data);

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

async function batchDeleteClients(req, res) {
    try {
        const { ids } = req.body;
        const result = await Client.deleteMany(ids);
        res.json({ success: true, ...result });
    } catch (err) {
        res.status(400).json({ success: false, message: err.message });
    }
}

router.post('/', fetchAllClient);
router.post('/Byadmin', fetchAdminClient);
router.post('/ById', fetchById);

router.post('/create', authController.register);
// router.post('/insert', upload.array('documents', 10), insertClient);

// router.put('/update_Client', upload.array('documents', 100), updateClient);

// Option A: userId comes from the URL, e.g. POST /Client/insert/123
router.post('/insert', upload.array('documents', 20), insertClient);
router.post('/insert/client-case',  insertClient);


// Option B: userId comes from an auth middleware attaching req.user
// router.post('/insert', authMiddleware, upload.array('documents', 10), (req, res) => { ... });

router.put('/update_Client/:id', upload.array('documents', 10), updateClient);


module.exports = router;

