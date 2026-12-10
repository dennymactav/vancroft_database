const express = require("express");
const uploadChatFile= require('../middleware/uploadChatFile');
const fs = require('fs');
const path = require('path');

const router = express.Router();
const { listChats, createOrTouchChat ,getChatMessages ,sendChatMessages,uploadChatAttachment,getChatMessagesLawyer} = require("../controllers/chatController");

router.get("/", listChats);
router.post("/createChat", sendChatMessages);
router.post("/messages", getChatMessages);
router.post("/listMessage", getChatMessages);


router.post("/LawyerMessages", getChatMessagesLawyer);

router.post("/upload", uploadChatFile.array("documents"), uploadChatAttachment);

module.exports = router;
