const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const assign = require('../models/assign');

const callAssign = async (req, res) => {

    try {

        const assigns = await assign.fetchAllassignRef_table();
        //console.table(assigns.map(assign => assign.toJSON()));

        res.json(assigns);

    } catch (error) {

        res.status(500).json({
            error: error.message
        });

    }

}


const register = async (req, res) => {
    try {
        const { id, report_date, report_period, private_intelligence_reports, status, userid, department, created_at, updated_at, schedule, location, client } = req.body;
        // Compress with Sharp
        const assign_create = await assign.create(req.body);

      
        res.status(201).json({
            success: true,
            assign: {
                id: assign_create.id,
                name: assign_create.username,
            }
        });
        console.log('assign submited:', JSON.stringify(assign_create));
    } catch (error) {
        console.error('Register error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during registration'
        });
    }
};

router.post('/assignReq', register);

router.get('/', callAssign);


//router.get('/image/:filename', authController.viewImage);

module.exports = router;