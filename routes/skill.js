const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const Skill = require('../models/skill');
const upload = require('../middleware/upload');
const fs = require('fs');
const path = require('path');

const fetchAllSkill = async (req, res) => {
    try {
        const { page, limit, skill,year } = req.body; // was req.query
        const data = await Skill.fetchAll(req.body);
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}

const fetchAdminSkill = async (req, res) => {
    try {
        const { page, limit, skill } = req.body; // was req.query
        const data = await Skill.fetchByAdmin({ page, limit, skill });
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}



// INSERT with multiple document upload
const { baseUploadDir, tempUploadDir } = upload;

const insertSkill = async (req, res) => {
    try {
          const { ...data } = req.body; // id + 
        // 1. Create skill first
        // Sequelize will generate the auto-increment ID
        const create = await Skill.create(data);

        const skillId = create.id;

        // 2. Create folder using generated ID
        const skillDir = path.join(
            baseUploadDir,
            String(skillId)
        );

        // fs.mkdirSync(skillDir, { recursive: true });

        // // 3. Move uploaded files from _temp to /{id}
        // if (req.files && req.files.length > 0) {
        //     const newFilePaths = [];

        //     for (const file of req.files) {
        //         const oldPath = file.path;

        //         const newPath = path.join(
        //             skillDir,
        //             file.filename
        //         );

        //         fs.renameSync(oldPath, newPath);

        //         newFilePaths.push(
        //             `/uploads/skill-documents/${skillId}/${file.filename}`
        //         );
        //     }

        //     // 4. Save paths into database
        //     create.documents = JSON.stringify(newFilePaths);
        //     const documents = JSON.stringify(newFilePaths);
        //     await Skill.update(skillId, {'documents': documents});
                
            


        //     await create;
        // }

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
const updateSkill = async (req, res) => {
    try {
        const { id, ...data } = req.body; // id + fields to update come in the body

        if (!id) {
            return res.status(400).json({ error: 'Skill id is required' });
        }

        const existing = await Skill.findById(id);
         console.log("🔎 findById result:", Number(id[0])); 
        if (!existing) {
            return res.status(404).json({ error: 'Skill not found' });
        }

        // handle newly uploaded files (multer)
      

        const updated = await Skill.update(id, data);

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

async function batchDeleteSkills(req, res) {
    try {
        const { ids } = req.body;
        const result = await Skill.deleteMany(ids);
        res.json({ success: true, ...result });
    } catch (err) {
        res.status(400).json({ success: false, message: err.message });
    }
}

router.post('/', fetchAllSkill);

router.post('/create', insertSkill);
// router.post('/insert', upload.array('documents', 10), insertSkill);

// router.put('/update_skill', upload.array('documents', 100), updateSkill);

// Option A: userId comes from the URL, e.g. POST /skill/insert/123
router.post('/insert', upload.array('documents', 20), insertSkill);


// Option B: userId comes from an auth middleware attaching req.user
// router.post('/insert', authMiddleware, upload.array('documents', 10), (req, res) => { ... });

router.put('/update_skill/:id', upload.array('documents', 10), updateSkill);
router.post('/batch_delete', batchDeleteSkills);


module.exports = router;

