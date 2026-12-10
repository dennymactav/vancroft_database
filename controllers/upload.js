const multer = require('multer');
const path = require('path');

const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, `uploads/lawyer-documents/${req.id}`);
    },
    filename: (req, file, cb) => {
      //  const uniqueName = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
        const uniqueName = `${file.originalname}`;
       
        cb(null, uniqueName + path.extname(file.originalname));
    }
});

const fileFilter = (req, file, cb) => {
    const allowedTypes = /jpeg|jpg|png|webp/;
    const isValid =
        allowedTypes.test(path.extname(file.originalname).toLowerCase()) &&
        allowedTypes.test(file.mimetype);

    isValid ? cb(null, true) : cb(new Error('Only image files are allowed'));
};

const upload = multer({
    storage,
    limits: { fileSize: 2 * 1024 * 1024 }, // 2MB limit
    fileFilter
});

module.exports = upload;