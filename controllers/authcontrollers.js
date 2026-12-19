const User = require('../models/user');
const Lawyer = require('../models/lawyer');
const Client = require('../models/client');
const fs = require('fs');
const path = require('path');
const sharp = require('sharp');
const crypto = require('crypto');
const upload = require('../middleware/upload');
const { UPLOAD_DIR ,TEMP_DIR,LAWYER_DIR} = require('../config/path');

const {
    generateTokenPair,
    refreshAccessToken,
    revokeRefreshToken,
    revokeAllUserTokens,
} = require('../utils/tokenService');

// ── Avatar helper ────────────────────────────────────────────────────


const serveImage = (baseDir) => (req, res) => {
    const userId = path.basename(req.params.userId);
    const filename = path.basename(req.params.filename);
    const filePath = path.join(baseDir, userId, filename);

    // prevent path traversal
    if (!filePath.startsWith(baseDir + path.sep)) {
        return res.status(400).json({ error: 'Invalid path' });
    }
    if (!fs.existsSync(filePath)) {
        return res.status(404).json({ error: 'Image not found' });
    }
    res.sendFile(filePath);
};

const saveAvatar = async (fileBuffer, userId) => {
    const filename = `${crypto.randomUUID()}.webp`;
    const outputPath = path.resolve(__dirname, `../profile/${userId}`, filename);

    await sharp(fileBuffer)
        .resize(500, 500, { fit: 'cover' }) // normalize dimensions
        .webp({ quality: 80 })              // convert + compress
        .toFile(outputPath);

    return filename;
};
const safeName = (name) => path.basename(name).replace(/[^a-zA-Z0-9._-]/g, '_');
const profileDir = path.join(__dirname, '..', 'uploads', 'profiles');
const processAvatar = async (file, userId) => {
    const dir = path.join(UPLOAD_DIR, String(userId));
    await fs.promises.mkdir(dir, { recursive: true });

    const filename = safeName(file.originalname);

    await sharp(file.path)
        .rotate() // respect EXIF orientation
        .resize(500, 500, { fit: 'cover' })
        .toFile(path.join(dir, filename));

    return filename;
};
const ImageLawyer = async (file, lawyer_id) => {
    const dir = path.join(LAWYER_DIR, String(lawyer_id));
    await fs.promises.mkdir(dir, { recursive: true });

    const filename = safeName(file.originalname);

    await sharp(file.path)
        .rotate() // respect EXIF orientation
        .resize(500, 500, { fit: 'cover' })
        .toFile(path.join(dir, filename));

    return filename;
};
// ── Register ─────────────────────────────────────────────────────────
// @route  POST /api/auth/register

const register = async (req, res) => {
    try {
        const { username, email, password, role ,lawyer_id } = req.body;
      
        const userExists = await User.findByEmail(email);
        if (userExists) {
            return res.status(400).json({
                success: false,
                message: 'User already exists with this email',
            });
        }

        let avatarFilename = null;
      
        const user = await User.create({
            username,
            email,
            password,
            role,
            avatar: avatarFilename,
        });
      
          if (req.file) {
            try {
                avatarFilename = await saveAvatar(req.file.buffer,user.id);
            } catch (imgErr) {
                console.error('Avatar processing error:', imgErr);
                return res.status(400).json({
                    success: false,
                    message: 'Invalid image file',
                });
            }
        }


        // ── Issue access + refresh tokens ───────────────────────────
        const { access_token, refresh_token } = await generateTokenPair(user);

        console.log('User created:', user);

        res.status(201).json({
            success: true,
            access_token,
            refresh_token,
            // Keep backward-compatible `token` field for old clients
            token: access_token,
            user: {
                id: user.id,
                name: user.username,
                email: user.email,
                role,
                avatar: avatarFilename,
            },
        });
    } catch (error) {
        console.error('Register error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during registration',
        });
    }
};

// ── Register Lawyer ──────────────────────────────────────────────────
// @route  POST /api/auth/register-lawyer

const registerLawyer = async (req, res) => {
    try {
        const { username, email, password,role ,lawyer_id} = req.body;
        console.log('Received registration data:', { username, email, password });

        const userExists = await User.findByEmail(email);
        if (userExists) {
            return res.status(400).json({
                success: false,
                message: 'User already exists with this email',
            });
        }

        const user = await User.createLawyer({
            username,
            email,
            password,
            role
        });
          const update_lawyer = await Lawyer.update(lawyer_id, {userid: user.id});
        console.log('Lawyer updated with user ID:', update_lawyer);


        const { access_token, refresh_token } = await generateTokenPair(user);

        res.status(201).json({
            success: true,
            access_token,
            refresh_token,
            token: access_token,
            user: {
                id: user.id,
                name: user.username,
                email: user.email,
            },
        });
    } catch (error) {
        console.error('Register error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during registration',
        });
    }
};

// ── Login ────────────────────────────────────────────────────────────
// @route  POST /api/auth/login

const login = async (req, res) => {
    try {
        const { email, password } = req.body;

        const isMatch = await User.comparePassword(password, email);
        if (!isMatch) {
            return res.status(401).json({
                success: false,
                message: 'Invalid credentials',
            });
        }

        const { access_token, refresh_token } = await generateTokenPair(isMatch);

        res.json({
            success: true,
            access_token,
            refresh_token,
            // Keep backward-compatible `token` field for old clients
            token: access_token,
            user: {
                id: isMatch.id,
                name: isMatch.username,
                email: isMatch.email,
                lawyer_id: isMatch.lawyer_id,
                avatar: isMatch.avatar,
                role: isMatch.role,
            },
        });
    } catch (error) {
        console.error('Login error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during login',
        });
    }
};

// ── Refresh Token ────────────────────────────────────────────────────
// @route  POST /api/auth/refresh-token
// This is the endpoint the Flutter ApiClient calls on 401.

const refreshToken = async (req, res) => {
    try {
        const { refresh_token } = req.body;

        if (!refresh_token) {
            return res.status(400).json({
                success: false,
                message: 'Refresh token is required',
            });
        }

        const tokens = await refreshAccessToken(refresh_token);

        res.json({
            success: true,
            access_token: tokens.access_token,
            refresh_token: tokens.refresh_token,
        });
    } catch (error) {
        console.error('Refresh token error:', error.message);
        res.status(401).json({
            success: false,
            message: error.message || 'Invalid or expired refresh token',
        });
    }
};

// ── Logout ───────────────────────────────────────────────────────────
// @route  POST /api/auth/logout
// Revokes the supplied refresh token so it can't be reused.

const logout = async (req, res) => {
    try {
        const { refresh_token } = req.body;

        if (refresh_token) {
            await revokeRefreshToken(refresh_token);
        }

        res.json({
            success: true,
            message: 'Logged out successfully',
        });
    } catch (error) {
        console.error('Logout error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during logout',
        });
    }
};

// ── Logout All Sessions ──────────────────────────────────────────────
// @route  POST /api/auth/logout-all
// Revokes every refresh token for the authenticated user.

const logoutAll = async (req, res) => {
    try {
        await revokeAllUserTokens(req.user.id);

        res.json({
            success: true,
            message: 'All sessions revoked successfully',
        });
    } catch (error) {
        console.error('Logout-all error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during logout',
        });
    }
};

// ── Profile ──────────────────────────────────────────────────────────
// @route  GET /api/auth/profile


const { baseUploadDir, tempUploadDir } = upload;

const profile = async (req, res) => {
    try {
        const user = await User.findById(req.user.id);

        res.json({
            success: true,
            user: {
                id: user.id,
                name: user.username,
                email: user.email,
                role: user.role,
            },
        });
    } catch (error) {
        res.status(500).json({
            success: false,
            message: 'Error fetching profile',
        });
    }
};

// ── Update Profile ───────────────────────────────────────────────────

const updateProfile = async (req, res) => {
    try {
        const userId = req.user.id; // assumes auth middleware sets req.user
        const { username, email, password,role } = req.body;
   const updates = {};
     
        console.log('Received profile update data:', { userId, username, email });
        console.log('req.file:', req.file ? { field: req.file.fieldname, size: req.file.size } : 'NONE');
console.log('req.body:', req.body);
        if (req.file &&role=='client' ) {
            try {
                avatarFilename = await processAvatar(req.file,req.user.id);
                updates.avatar = avatarFilename;
                 await Client.update(req.user.id, { avatar: avatarFilename });
           
            } catch (imgErr) {
                console.error('Avatar processing error:', imgErr);
                return res.status(400).json({
                    success: false,
                    message: 'Invalid image file',
                });
            }
        }
        if (req.file &&role=='lawyer' ) {
            try {
                avatarFilename = await ImageLawyer(req.file,req.user.id);
                updates.avatar = avatarFilename;
                const lawyer = await Lawyer.update(req.user.lawyer_id, { avatar: avatarFilename });
            } catch (imgErr) {
                console.error('Avatar processing error:', imgErr);
                return res.status(400).json({
                    success: false,
                    message: 'Invalid image file',
                });
            }
        }


        // Find the user first
        const user = await User.findById(userId);
        if (!user) {
            return res.status(404).json({
                success: false,
                message: 'User not found',
            });
        }

        // If email is being changed, make sure it's not taken by someone else
        if (email && email !== user.email) {
            const emailTaken = await User.findByEmail(email);
            if (emailTaken) {
                return res.status(400).json({
                    success: false,
                    message: 'Email is already in use by another account',
                });
            }
        }

        // Build update object with only provided fields
        if (username !== undefined) updates.username = username;
        if (email !== undefined) updates.email = email;
        if (password !== undefined) updates.password = password; // hashed automatically by hook, same as create

        await User.update(userId, updates);

        console.log('User updated:', userId);

        res.status(200).json({
            success: true,
            message: 'Profile updated successfully',
            user: {
                id: user.id,
                name: updates.username || user.username,
                email: updates.email || user.email,
                role: user.role,
            },
        });
    } catch (error) {
        console.error('Update profile error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during profile update',
        });
    }
};

// ── View Image ───────────────────────────────────────────────────────

const viewImage = (req, res) => {
    const filePath = path.resolve(__dirname, '../pic', req.params.filename);

    console.log('File exists:', fs.existsSync(filePath));

    const picDir = path.resolve(__dirname, '../pic');
    if (!filePath.startsWith(picDir))
        return res.status(400).json({ error: 'Invalid filename' });

    if (!fs.existsSync(filePath))
        return res.status(404).json({ error: 'Image not found' });

    res.sendFile(filePath);
};
const viewProfileImage = serveImage(UPLOAD_DIR);
const viewLawyerImage  = serveImage(LAWYER_DIR);

module.exports = {
    register,
    registerLawyer,
    login,
    refreshToken,
    logout,
    logoutAll,
    profile,
    updateProfile,
    viewProfileImage,
    viewLawyerImage,
    viewImage,
};