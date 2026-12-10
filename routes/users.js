const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const uploadProfile = require('../middleware/uploadProfile');
const fs = require('fs');
const path = require('path');

const authController = require('../controllers/authcontrollers');
const User = require('../models/user');

const callUer = async (req, res) => {

    try {

        const users = await User.fetchAllUsers();
        //console.table(users.map(user => user.toJSON()));

        res.json(users);

    } catch (error) {

        res.status(500).json({
            error: error.message
        });

    }

}



router.get('/', callUer);

router.post('/create', authController.register);

router.post('/create-lawyer', authController.registerLawyer);

router.post('/create', uploadProfile.single('avatar'), authController.register);

router.post('/login', authController.login);
router.get('/image/:filename', authController.viewImage);

module.exports = router;