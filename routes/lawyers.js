const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const Lawyer = require('../models/lawyer');
const upload = require('../middleware/upload');
const fs = require('fs');
const path = require('path');

const fetchAllLawyer = async (req, res) => {
    try {
        const { page, limit, skill,status_available,status_payment,id } = req.body; // was req.query
        const data = await Lawyer.fetchAll(req.body);
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}



// INSERT with multiple document upload
const fetchAdminLawyer = async (req, res) => {
    try {
        const { page, limit, skill } = req.body; // was req.query
        const data = await Lawyer.fetchByAdmin({ page, limit, skill });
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
        const data = await Lawyer.findById(req.body);
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}

const { baseUploadDir, tempUploadDir } = upload;

const insertLawyer = async (req, res) => {
    try {
        const {  username, email, case_counts, name, role,
    created_at, avatar, skill, price, userid,status_payment,status_available,documents,password
 } = req.body;

        // 1. Create lawyer first
        // Sequelize will generate the auto-increment ID
        const create = await Lawyer.create(req.body);

        const lawyer_id = create.id;

        // 2. Create folder using generated ID
        const lawyerDir = path.join(
            baseUploadDir,
            String(lawyer_id)
        );

        fs.mkdirSync(lawyerDir, { recursive: true });

        // 3. Move uploaded files from _temp to /{id}
        if (req.files && req.files.length > 0) {
            const newFilePaths = [];

            for (const file of req.files) {
                const oldPath = file.path;

                const newPath = path.join(
                    lawyerDir,
                    file.filename
                );

                fs.renameSync(oldPath, newPath);

                newFilePaths.push(
                    `/uploads/lawyer-documents/${lawyer_id}/${file.filename}`
                );
            }

            // 4. Save paths into database
            create.documents = JSON.stringify(newFilePaths);
            const documents = JSON.stringify(newFilePaths);
            await Lawyer.update(lawyer_id, {'documents': documents});
                
            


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
const updateLawyer = async (req, res) => {
    try {
        const { id, ...data } = req.body; // id + fields to update come in the body

        if (!id) {
            return res.status(400).json({ error: 'Lawyer id is required' });
        }

        const existing = await Lawyer.findById(id);
         console.log("🔎 findById result:", Number(id[0])); 
        if (!existing) {
            return res.status(404).json({ error: 'Lawyer not found' });
        }

        // handle newly uploaded files (multer)
        if (req.files && req.files.length > 0) {
            const newFilePaths = req.files.map(
                file => `/uploads/lawyer-documents/${id}/${file.filename}`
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

        const updated = await Lawyer.update(id, data);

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

async function batchDeleteLawyers(req, res) {
    try {
        const { ids } = req.body;
        const result = await Lawyer.deleteMany(ids);
        res.json({ success: true, ...result });
    } catch (err) {
        res.status(400).json({ success: false, message: err.message });
    }
}

router.post('/', fetchAllLawyer);
router.post('/Byadmin', fetchAdminLawyer);
router.post('/ById', fetchById);
router.post('/batch-delete', batchDeleteLawyers);


router.post('/create', authController.register);
// router.post('/insert', upload.array('documents', 10), insertLawyer);

// router.put('/update_lawyer', upload.array('documents', 100), updateLawyer);

// Option A: userId comes from the URL, e.g. POST /lawyer/insert/123
router.post('/insert', upload.array('documents', 20), insertLawyer);


// Option B: userId comes from an auth middleware attaching req.user
// router.post('/insert', authMiddleware, upload.array('documents', 10), (req, res) => { ... });

router.put('/update_lawyer/:id', upload.array('documents', 10), updateLawyer);


module.exports = router;

