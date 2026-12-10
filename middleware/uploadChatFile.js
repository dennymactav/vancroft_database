const multer = require('multer');
const path = require('path');
const fs = require('fs');

const uploadDir = path.join(__dirname, '..', 'uploads', 'chat-documents');

// Body values are user input, so strip anything that could escape the folder
const safe = (v) => String(v ?? '').replace(/[^\w-]/g, '');

const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    // Dio sends text fields before files, so these are already in req.body
    const folder = `${safe(req.body.chatId)}`;
    const dir = path.join(uploadDir, folder);
    fs.mkdirSync(dir, { recursive: true });
    cb(null, dir);
  },
  filename: (req, file, cb) => {
    const unique = `${Date.now()}_${Math.round(Math.random() * 1e9)}`;
    cb(null, `${unique}${path.extname(file.originalname).toLowerCase()}`);
  },
});

const allowedExt = ['.jpg', '.jpeg', '.png', '.webp', '.pdf', '.doc', '.docx'];

const fileFilter = (req, file, cb) => {
  const ext = path.extname(file.originalname).toLowerCase();
  allowedExt.includes(ext)
    ? cb(null, true)
    : cb(new Error('Only jpg, png, webp, pdf, doc and docx files are allowed'));
};

const uploadChatFile = multer({
  storage,
  limits: { fileSize: 10 * 1024 * 1024 }, // 2 MB is small for PDFs
  fileFilter,
});

module.exports = uploadChatFile;