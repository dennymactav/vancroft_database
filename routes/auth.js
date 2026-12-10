// ── Auth Routes ──────────────────────────────────────────────────────
// Public:    POST /api/auth/login
//            POST /api/auth/register
//            POST /api/auth/refresh-token
//            POST /api/auth/logout
// Protected: GET  /api/auth/profile
//            PUT  /api/auth/update-profile
//            POST /api/auth/logout-all

const express = require('express');
const router = express.Router();
const authController = require('../controllers/authcontrollers');
const { protect } = require('../middleware/auth');
const uploadProfile = require('../middleware/uploadProfile');
const uploadProfileLawyer = require('../middleware/uploadProfileLawyer');

// ── Public routes (no token needed) ─────────────────────────────────
router.post('/login', authController.login);
router.post('/profile', authController.profile);
//router.post('/register', authController.register);
router.post('/register', uploadProfile.single('avatar'), authController.register);
router.post('/register-lawyer', authController.registerLawyer);
router.post('/refresh-token', authController.refreshToken);
router.post('/logout', authController.logout);
router.get('/profile-image/:userId/:filename', authController.viewProfileImage);
router.get('/lawyer-image/:userId/:filename', authController.viewLawyerImage);

// ── Protected routes (valid access token required) ──────────────────
router.get('/profile', protect, authController.profile);
router.put('/update-profile', protect, uploadProfile.single('documents') ,authController.updateProfile);
router.put('/update-profile-lawyer', protect, uploadProfileLawyer.single('documents') ,authController.updateProfile);
router.post('/logout-all', protect, authController.logoutAll);

module.exports = router;
