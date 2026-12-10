const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const service_law = require('../models/services_law');

const service_law = async (req, res) => {

    try {

        const concrieges = await service_law.fetchAllservice_law();
        //console.table(concrieges.map(concriege => service_law.toJSON()));

        res.json(concrieges);

    } catch (error) {

        res.status(500).json({
            error: error.message
        });

    }

}


const register = async (req, res) => {
    try {
        const { request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes } = req.body;
        // Compress with Sharp
        const user = await service_law.create({ request_type, subject, description, priority, status, assigned_to, contact_name, contact_email, contact_phone, requested_date, requested_time, notes });

        const token = generateToken(user.id);

        res.status(201).json({
            success: true,
            token,
            user: {
                id: user.id,
                name: user.username,
                email: user.email
            }
        });
       // console.log('concriege submited:', JSON.stringify(user));
    } catch (error) {
        console.error('Register error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during registration'
        });
    }
};

router.post('/service-register', register);

router.get('/', service_law);


//router.get('/image/:filename', authController.viewImage);

module.exports = router;