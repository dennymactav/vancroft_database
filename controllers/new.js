async function uploadChatAttachment(req, res) {
  try {
    if (!req.files || req.files.length === 0) {
      return res.status(400).json({ error: "No files uploaded" });
    }

    const baseUrl = `${req.protocol}://${req.get("host")}`;

    const documents = req.files.map((file) => ({
      url: `${baseUrl}/uploads/${file.filename}`,
      fileName: file.originalname,
      fileType: file.mimetype,
      fileSize: file.size,
    }));

    // optional: log/persist chat_id, sender_id, lawyer_id, client_id from req.body here
    // e.g. await ChatList.appendAttachment(req.body.chat_id, documents[0]);

    res.status(201).json({
      url: documents[0].url, // convenience for single-file callers
      documents,
    });
  } catch (err) {
    console.error("uploadChatAttachment error:", err);
    res.status(500).json({ error: err.message });
  }
}

module.exports = { listChats, createOrTouchChat, getChatMessages, sendChatMessages, uploadChatAttachment };