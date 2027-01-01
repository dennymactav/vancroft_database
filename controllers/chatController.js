const { json } = require("express");
const pool = require("../config/db");
const { mapChatRow, mapMessageRow } = require("../utils/mapRow");


const ALLOWED_COLUMNS = ["id", "user_id", "chat_id", "title", "last_message", "last_message_at","lawyer_user_id" ,"created_at", "updated_at", "lawyer_id", "client_id"];
// Columns from concierge_requests, prefixed with the "c" alias
const REQUEST_SELECT = ALLOWED_COLUMNS.map(col => `c.${col}`).join(', ');

// Columns from users (no password), aliased to avoid name collisions
const CONCRIEGE_SELECT = [
    `id`, `user_id`, `subject`, `description`, `assigned_to`, `client_name`, `contact_email`, `contact_phone`, `requested_date`, `requested_time`, `case_name`, `created_at`, `updated_at`, `client_id`, `lawyer_id`, `lawyer_name`, `avatar`, `status`, `total_cost`];


// ───────── Shared SQL fragments for "latest concierge request per pair" ─────────

// Full datetime string "YYYY-MM-DD HH:mm:ss" built from requested_date + requested_time.
// No timezone suffix, so Flutter's _toClockZone treats it as server time.
// Falls back to the date of updated_at if requested_date is NULL.
const REQUEST_DATETIME_SQL = `
  DATE_FORMAT(
    TIMESTAMP(
      COALESCE(cr.requested_date, DATE(cr.updated_at)),
      cr.requested_time
    ),
    '%Y-%m-%d %H:%i:%s'
  )
`;

// Only consider requests that actually have a requested_time, so a newer
// request with a NULL time can't hide the real one.
// Add e.g.  AND x.status IN ('paid', 'accepted')  if only some requests should count.
const LATEST_REQUEST_JOIN_SQL1 = `
  LEFT JOIN concierge_requests cr
    ON cr.id = (
      SELECT MAX(x.id)
      FROM concierge_requests x
      WHERE x.lawyer_id = c.lawyer_id
        AND x.client_id = c.client_id
        AND x.requested_time IS NOT NULL
    )
`;
const LATEST_REQUEST_JOIN_SQL = `
  LEFT JOIN concierge_requests cr
    ON cr.id = (
      SELECT MAX(x.id)
      FROM concierge_requests x
      WHERE x.lawyer_id = c.lawyer_id
        AND x.client_id = c.client_id
        AND x.requested_time IS NOT NULL
    )
`;


// GET /chatList -> used by getList("chatList") to populate the sidebar
async function listChats(req, res) {
  try {
    const [rows] = await pool.query(
      "SELECT * FROM chat_list ORDER BY last_message_at DESC"
    );
    res.json(rows.map(mapChatRow));
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
}

// GET /chatList/lawyer/:lawyer_id  (or POST with { lawyer_id } in body)
// Fetch all chat threads belonging to a specific lawyer
async function getChats(req, res) {
  try {
    // const lawyer_id = req.params.lawyer_id || req.body.lawyer_id || req.query.lawyer_id;
     const { chat_id, lawyer_id, user_id, client_id,last_message, last_message_at, client_message, lawyer_message } = req.body;
   

    if (!lawyer_id&& !client_id) {
      return res.status(400).json({ error: "lawyer_id is required" });
    }
if(lawyer_id)
  {  const [rows] = await pool.query(
      "SELECT * FROM chat_list WHERE lawyer_id = ? ORDER BY last_message_at DESC",
      [lawyer_id]
    );

    if (rows.length === 0) {
      return res.status(200).json({ empty: true, chats: [] });
    }
  }

if(client_id)
  {  const [rows] = await pool.query(
      "SELECT * FROM chat_list WHERE client_id = ? ORDER BY last_message_at DESC",
      [client_id]
    );

    if (rows.length === 0) {
      return res.status(200).json({ empty: true, chats: [] });
    }
  }

    // parse message JSON back into arrays for each row before returning
    const chats = rows.map((row) => {
      let messageArray = [];
      try {
        messageArray = row.message ? JSON.parse(row.message) : [];
      } catch {
        messageArray = [];
      }
      return mapChatRow({ ...row, message: messageArray });
    });

    res.json({ empty: false, chats });
  } catch (err) {
    console.error("getChatsByLawyer error:", err);
    res.status(500).json({ error: err.message });
  }
}
// POST /chatList
// Two use cases share this endpoint, matching createItem("chatList", payload):
//  1) create a brand new conversation thread   -> { title, user_id, type }
//  2) upsert last_message/last_message_at as a REST fallback for the
//     "persistLastMessage" call in Chat.js (kept in sync if a socket drops) -> { chat_id, last_message, last_message_at }
async function createOrTouchChat(req, res) {
  try {
    const { chat_id, lawyer_id, user_id, last_message, last_message_at, client_message, 
      lawyer_user_id, client_id, client_name, lawyer_name,
      lawyer_message } = req.body;
    console.log("createOrTouchChat called with:", req.body);

    if (chat_id) {
      const [existingRows] = await pool.query(
        "SELECT * FROM chat_list WHERE id = ?",
        [chat_id]
      );

      if (existingRows.length > 0) {
        const fields = [];
        const values = [];

        if (last_message !== undefined) {
          fields.push("last_message = ?");
          values.push(last_message);
        }

        if (client_message !== undefined) {
          fields.push("client_message = ?");
          values.push(client_message);
        }

        if (last_message_at !== undefined) {
          fields.push("last_message_at = ?");
          values.push(last_message_at);
        }

        if (fields.length > 0) {
          await pool.query(
            `UPDATE chat_list SET ${fields.join(", ")} WHERE id = ?`,
            [...values, chat_id]
          );
        }

        const [updatedRows] = await pool.query(
          "SELECT * FROM chat_list WHERE id = ?",
          [chat_id]
        );
        return res.json(mapChatRow(updatedRows[0]));
      }
      // fall through to create if the id didn't match an existing row
    }

    const [result] = await pool.query(
      `INSERT INTO chat_list ( user_id, lawyer_id, last_message, last_message_at,lawyer_user_id)
       VALUES (?, ?, ?, ? ,? )`,
      [
        user_id || null,
        lawyer_id || null,
        last_message || "",
        last_message_at || new Date(),
            lawyer_user_id || null,
    
      ]
    );

    const [createdRows] = await pool.query(
      "SELECT * FROM chat_list WHERE id = ?",
      [result.insertId]
    );

    res.status(201).json(mapChatRow(createdRows[0]));
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
}

// GET /chatList/:chatId/messages -> used by getMessages(chatId) to hydrate history

// POST /chatList/:chatId/messages
// Insert an array of messages for a chat, and keep chat_list.last_message
// in sync as a REST fallback (mirrors createOrTouchChat's "touch" behavior).
// body: { messages: [ { sender_id, text, type, file_name, file_type, file_url }, ... ] }
async function uploadChatAttachment(req, res) {
  try {
    const { chat_id, client_id, lawyer_id, client_message ,role,client_name,lawyer_name,chatId,lawyer_user_id} = req.body;

        console.log('Received payment data:', lawyer_name);



    if (!client_id || !lawyer_id) {
      return res.status(400).json({ error: "client_id and lawyer_id are required" });
    }

    const hasFiles = req.files && req.files.length > 0;
    const hasText = client_message && client_message.trim().length > 0;

    if (!hasFiles && !hasText) {
      return res.status(400).json({ error: "Message text or at least one file is required" });
    }

    const baseUrl = `${req.protocol}://${req.get("host")}`;

    // Build the content array your Flutter _parseMessageContent expects:
    // [{ text: <url>, type: 'file' }, ..., "plain text"]
    const contentItems = [];

    if (hasFiles) {
      req.files.forEach((file) => {
        contentItems.push({
          fileUrl: `/uploads/chat-documents/${chatId}/${file.filename}`,
          type: "file",
          role:role,
          fileName: file.originalname,
          fileType: file.mimetype,
          fileSize: file.size,
        });
      });
    }

    if (hasText) {
      contentItems.push(client_message.trim());
    }

    let threadId = chatId;
    let existingRow = null;

    // If a chat_id was passed, try to load it directly
    if (threadId) {
      const [rows] = await pool.query("SELECT * FROM chat_list WHERE id = ?", [threadId]);
      if (rows.length > 0) existingRow = rows[0];
    }

    // Fall back to matching by client/lawyer pair, same pattern as sendChatMessages
    if (!existingRow) {
      const [rows] = await pool.query(
        "SELECT * FROM chat_list WHERE client_id = ? AND lawyer_id = ?",
        [client_id, lawyer_id]
      );
      if (rows.length > 0) existingRow = rows[0];
    }

    if (existingRow) {
      threadId = existingRow.id;

      // parse whatever is already stored, default to [] if null/invalid
      let existingMessages = [];
      try {
        existingMessages = existingRow.message ? JSON.parse(existingRow.message) : [];
        if (!Array.isArray(existingMessages)) existingMessages = [];
      } catch {
        existingMessages = [];
      }

      const updatedMessages = [...existingMessages, ...contentItems];
      const encodedMessages = JSON.stringify(updatedMessages);

      await pool.query(
        "UPDATE chat_list SET message = ?, last_message = ?, client_message = ?, last_message_at = NOW() WHERE id = ?",
        [encodedMessages, encodedMessages, encodedMessages, threadId]
      );
    } else {
      const encodedMessages = JSON.stringify(contentItems);

      const [result] = await pool.query(
        "INSERT INTO chat_list (lawyer_id, client_id,client_name,lawyer_name, message, last_message, client_message, last_message_at,lawyer_user_id) VALUES (?, ?, ?, ?, ?,?,?, NOW(),?)",
        [lawyer_id, client_id, client_name,lawyer_name,  encodedMessages, encodedMessages, encodedMessages, lawyer_user_id]
      );
      threadId = result.insertId;
    }

    const [rows] = await pool.query("SELECT * FROM chat_list WHERE id = ?", [threadId]);
    const row = rows[0];

    // parse message back into an array for the response
    let messageArray = [];
    try {
      messageArray = row.message ? JSON.parse(row.message) : [];
    } catch {
      messageArray = [];
    }

    res.status(201).json({ ...row, message: messageArray });
  } catch (err) {
    console.error("uploadChatAttachment error:", err);
    res.status(500).json({ error: err.message });
  }
}
// Builds a Dart-Map-style string: {text: hi, lawyer_id: 12, client_id: 4, role: client, isMe: true}
function toMapString(obj) {
  const parts = Object.entries(obj)
    .filter(([, v]) => v !== undefined)
    .map(([k, v]) => `${k}: ${v}`);
  return `{${parts.join(", ")}}`;
}

async function sendChatMessages(req, res) {
  try {
    const { lawyer_id, client_id, messages } = req.body;

    if (!Array.isArray(messages) || messages.length === 0) {
      return res.status(400).json({ error: "messages must be a non-empty array" });
    }
    if (!client_id || !lawyer_id) {
      return res.status(400).json({ error: "client_id and lawyer_id are required" });
    }

    // Build each entry in the exact string-object format the client expects
    const newTexts = messages.map((m) =>
      toMapString({
        text: m.text ?? "",
        lawyer_id: m.lawyer_id ?? lawyer_id,
        client_id: m.client_id ?? client_id,
        role: m.role ?? "client",
      })
    );

    const [existingRows] = await pool.query(
      "SELECT * FROM chat_list WHERE client_id = ? AND lawyer_id = ?",
      [client_id, lawyer_id]
    );

    let threadId;

    if (existingRows.length > 0) {
      threadId = existingRows[0].id;

      let existingMessages = [];
      try {
        existingMessages = existingRows[0].message
          ? JSON.parse(existingRows[0].message)
          : [];
        if (!Array.isArray(existingMessages)) existingMessages = [];
      } catch {
        existingMessages = [];
      }

      const updatedMessages = [...existingMessages, ...newTexts];

      await pool.query(
        "UPDATE chat_list SET message = ?, last_message = ?, client_message = ?, last_message_at = NOW() WHERE id = ?",
        [
          JSON.stringify(updatedMessages),
          JSON.stringify(updatedMessages),
          JSON.stringify(updatedMessages),
          threadId,
        ]
      );
    } else {
      const [result] = await pool.query(
        "INSERT INTO chat_list (lawyer_id, client_id, message, last_message, client_message, last_message_at) VALUES (?, ?, ?, ?, ?, NOW())",
        [
          lawyer_id,
          client_id,
          JSON.stringify(newTexts),
          JSON.stringify(newTexts),
          JSON.stringify(newTexts),
        ]
      );
      threadId = result.insertId;
    }

    const [rows] = await pool.query("SELECT * FROM chat_list WHERE id = ?", [threadId]);
    const row = rows[0];

    let messageArray = [];
    try {
      messageArray = row.message ? JSON.parse(row.message) : [];
    } catch {
      messageArray = [];
    }

    res.status(201).json({ ...row, message: messageArray });
  } catch (err) {
    console.error("sendChatMessages error:", err);
    res.status(500).json({ error: err.message });
  }
}



async function getChatMessagesLawyer(req, res) {
  try {
    let { lawyer_id, client_id, page, limit, is_online } = req.body;
    page = Math.max(parseInt(page, 10) || 1, 1);
    limit = Math.min(Math.max(parseInt(limit, 10) || 20, 1), 100);
    const offset = (page - 1) * limit;

    const params = [];
    const conditions = [];

    if (lawyer_id) {
      conditions.push(`c.lawyer_id = ?`);
      params.push(lawyer_id);
    }
    if (client_id) {
      conditions.push(`c.client_id = ?`);
      params.push(client_id);
    }
    // 0 is a valid value, so don't rely on truthiness
    if (is_online !== undefined && is_online !== null && is_online !== "") {
      // isOnline now lives on list_lawyer
      conditions.push(`l.isOnline = ?`);
      params.push(is_online === true || is_online === 1 || is_online === "1" || is_online === "true" ? 1 : 0);
    }

    if (conditions.length === 0) {
      return res.status(400).json({ error: "lawyer_id or client_id is required" });
    }

    const fromClause = `
      FROM chat_list c
  JOIN list_lawyer l
    ON l.id = c.lawyer_id
  LEFT JOIN concierge_requests cr
    ON cr.client_id = c.client_id
   OR cr.lawyer_id = l.id      -- adjust to l.userid / cr.user_id per your data
  WHERE ${conditions.join(" AND ")}
`;
    const fromClause1 = `
  FROM chat_list c
  JOIN list_lawyer l
    ON l.id = c.lawyer_id
      LEFT JOIN concierge_requests cr
        ON cr.id = (
          SELECT MAX(x.id)
          FROM concierge_requests x
    WHERE x.client_id = c.client_id
      AND  x.lawyer_id = c.lawyer_id
        )
    RIGHT JOIN list_lawyer l
        ON  c.lawyer_id = l.id
      WHERE ${conditions.join(" AND ")}
    `;

    const query = `
      SELECT
        c.*,
    cr.id              AS request_id,
    cr.user_id         AS request_user_id,
    cr.subject         AS request_subject,
    cr.description     AS request_description,
    cr.assigned_to     AS request_assigned_to,
    cr.client_name     AS request_client_name,
    cr.contact_email   AS request_contact_email,
    cr.contact_phone   AS request_contact_phone,
    cr.requested_time  AS request_time,
    cr.lawyer_price      AS price,
    cr.case_name       AS request_case_name,
    cr.lawyer_name     AS request_lawyer_name,
    cr.avatar          AS request_avatar,
    cr.status          AS request_status,
    cr.requested_time     AS request_time,
    cr.requested_date     AS request_date,
    cr.total_cost      AS request_total_cost,
    cr.created_at      AS request_created_at,
    cr.updated_at      AS request_updated_at,
    l.id              AS lawyer_row_id,
    l.userid         AS lawyer_user_id,
    l.name             AS lawyer_display_name,
    l.isOnline         AS lawyer_is_online
      ${fromClause}
      ORDER BY c.last_message_at DESC
      LIMIT ${limit} OFFSET ${offset}
    `;

    const countQuery = `SELECT COUNT(*) AS total ${fromClause}`;

    const [rows] = await pool.execute(query, params);
    const [[{ total }]] = await pool.execute(countQuery, params);
console.log('get lawyer messages'+rows[0]?.lawyer_price, Object.keys(rows[0] || {}));
   // console.log("getChatMessagesLawyer result:", rows); // Log the raw result for debugging
    res.json({ rows, total, page, limit, lawyer_id, client_id, is_online });
  } catch (err) {
    console.error("getChatMessagesLawyer error:", err);
    res.status(500).json({ error: err.message });
  }
}

// ───────── Shared: chat_list + latest concierge request for the pair ─────────
const CHAT_WITH_REQUEST_SELECT = `
  SELECT
    c.*,
    cr.requested_date AS request_date,
    cr.requested_time AS request_time_only,
    ${REQUEST_DATETIME_SQL} AS request_time,
    cr.case_name      AS request_case_name,
    cr.lawyer_name    AS request_lawyer_name,
    cr.avatar         AS request_avatar,
    cr.status         AS request_status,
    cr.total_cost     AS request_total_cost,
    cr.created_at     AS request_created_at,
    cr.updated_at     AS request_updated_at
`;

const CHAT_WITH_REQUEST_JOIN = `
  FROM chat_list c
  LEFT JOIN concierge_requests cr
    ON cr.id = (
      SELECT MAX(x.id)
      FROM concierge_requests x
      WHERE x.lawyer_id = c.lawyer_id
        AND x.client_id = c.client_id
    )
`;

async function getChatMessages(req, res) {
  try {
    const { lawyer_id, client_id } = req.body;

    if (!lawyer_id || !client_id) {
      return res.status(400).json({ error: "lawyer_id and client_id are required" });
    }

    const [rows] = await pool.query(
      `${CHAT_WITH_REQUEST_SELECT}
       ${CHAT_WITH_REQUEST_JOIN}
       WHERE c.lawyer_id = ? AND c.client_id = ?
       ORDER BY c.id ASC`,
      [lawyer_id, client_id]
    );
     // Log the raw result for debugging

    // Still a plain array, so Flutter's `response.data as List` keeps working.
    res.json(rows);
  } catch (err) {
   // console.error("getChatMessages error:", err);
    res.status(500).json({ error: err.message });
  }
}

module.exports = { listChats, createOrTouchChat, getChatMessages, sendChatMessages, uploadChatAttachment,getChatMessagesLawyer,getChats };
