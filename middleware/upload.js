// middleware/upload.js
const multer = require('multer');
const path = require('path');
const fs = require('fs');

const baseUploadDir = path.join(__dirname, '..', 'uploads', 'lawyer-documents');
const profileDir = path.join(__dirname, '..', 'uploads', 'profiles');
const tempUploadDir = path.join(baseUploadDir, '_temp');

fs.mkdirSync(tempUploadDir, { recursive: true });

const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        // UPDATE flow: id is already known from the route param
        const existingId = req.params.id;

        if (existingId) {
            const safeId = String(existingId).replace(/[^a-zA-Z0-9_-]/g, '');
            if (!safeId) return cb(new Error('Invalid id'));

            const userDir = path.join(baseUploadDir, safeId);
            fs.mkdir(userDir, { recursive: true }, (err) => {
                if (err) return cb(err);
                cb(null, userDir);
            });
            return;
        }

        // INSERT flow: no id yet — stage in temp, controller moves it after create()
        cb(null, tempUploadDir);
    },
    filename: (req, file, cb) => {
        const uniqueSuffix = Date.now() + '-' + Math.round(Math.random() * 1e9);
        const ext = path.extname(file.originalname);
        cb(null, `${file.fieldname}-${uniqueSuffix}${ext}`);
    }
});

const fileFilter = (req, file, cb) => {
    const allowedTypes = /pdf|doc|docx|jpg|jpeg|png/;
    const extValid = allowedTypes.test(path.extname(file.originalname).toLowerCase());
    const mimeValid = allowedTypes.test(file.mimetype);
    if (extValid && mimeValid) cb(null, true);
    else cb(new Error('Only PDF, DOC, DOCX, JPG, JPEG, PNG files are allowed'));
};

const upload = multer({
    storage,
    fileFilter,
    limits: { fileSize: 5 * 1024 * 1024, files: 10 }
});


module.exports = upload;
module.exports.baseUploadDir = baseUploadDir;
module.exports.tempUploadDir = tempUploadDir;