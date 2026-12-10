// config/paths.js
const path = require('path');
const UPLOAD_DIR = path.resolve(__dirname, '..', 'uploads', 'profiles');
const LAWYER_DIR = path.resolve(__dirname, '..', 'uploads', 'profile_lawyer');
const TEMP_DIR = path.resolve(__dirname, '..', 'uploads', 'tmp');
const fs = require('fs');

fs.mkdirSync(UPLOAD_DIR, { recursive: true });
fs.mkdirSync(LAWYER_DIR, { recursive: true });
fs.mkdirSync(TEMP_DIR, { recursive: true });

module.exports = {
  UPLOAD_ROOT: path.join(__dirname, '..', 'uploads'), // adjust to reach project root
  UPLOAD_DIR,
  LAWYER_DIR,
  TEMP_DIR
};