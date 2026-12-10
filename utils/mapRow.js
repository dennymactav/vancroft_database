// Converts a raw `messages` table row (snake_case columns) into the shape
// Chat.js already expects (camelCase for file fields), matching what the
// old getMessages()/onReceiveMessage() payloads looked like.
function mapMessageRow(row) {
  return {
    id: String(row.id),
    chat_id: String(row.chat_id),
    sender_id: row.sender_id,
    text: row.text,
    message:row.text,
   };
}

// Adds `chat_id` alongside `id` so `item.chat_id ?? item.id` in the frontend
// works without changes, whichever it reads first.
function mapChatRow(row) {
  return {
    ...row,
    chat_id: String(row.id),
  };
}

module.exports = { mapMessageRow, mapChatRow };
