const multer = require('multer');
const path = require('path');
const { TEMP_DIR } = require('../config/path');
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, `${TEMP_DIR}`); // make sure this folder exists
          console.log('req.user:', req.user)
  
    },
    filename: (req, file, cb) => {
        const ext = path.extname(file.originalname);
        const uniqueName = `${file.originalname}`;
              
        cb(null,  path.extname(file.originalname));
    }
});

const fileFilter = (req, file, cb) => {
    const allowedTypes = /jpeg|jpg|png|webp/;
    const isValid =
        allowedTypes.test(path.extname(file.originalname).toLowerCase()) &&
        allowedTypes.test(file.mimetype);

    isValid ? cb(null, true) : cb(new Error('Only image files are allowed'));
};

const uploadProfileLawyer = multer({
    storage,
    fileFilter,
    limits: { fileSize: 5 * 1024 * 1024 } // 5MB
});

module.exports = uploadProfileLawyer;