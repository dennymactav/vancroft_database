const express = require("express");
const router = express.Router();
const { listChats, createOrTouchChat, getChatMessages,sendChatMessages } = require("../controllers/chatController");

//router.get("/", listChats);
router.post("/", createOrTouchChat);
//router.get("/:chatId/messages", getChatMessages);
router.post("/:chatId/messages", sendChatMessages); 

module.exports = router;