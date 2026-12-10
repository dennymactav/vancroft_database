/**
 * Presence service (single server instance).
 * In-memory counter of live sockets per user = source of truth for "online now".
 * DB (users.is_online / last_seen) is only touched on real state changes.
 */
const User = require('../models/user');

const counts = new Map(); // String(userId) -> number of live sockets
const key = (id) => String(id); // token ids are numbers, handshake ids are strings

async function setOnline(userId) {
  const k = key(userId);
  const n = (counts.get(k) || 0) + 1;
  counts.set(k, n);

  if (n === 1) {
    try {
      await User.setOnline(userId);
    } catch (err) {
      console.error('presence setOnline DB error:', err.message);
    }
    return true; // first socket
  }
  return false;
}

async function setOffline(userId) {
  const k = key(userId);
  if (!counts.has(k)) return false; // never counted -> nothing to do

  const n = counts.get(k) - 1;
  if (n <= 0) {
    counts.delete(k);
    try {
      await User.setOffline(userId); // also stamps last_seen
    } catch (err) {
      console.error('presence setOffline DB error:', err.message);
    }
    return true; // last socket
  }
  counts.set(k, n);
  return false;
}

function isOnline(userId) {
  return (counts.get(key(userId)) || 0) > 0;
}

function onlineIds() {
  return [...counts.keys()]; // strings
}

async function getLastSeen(userId) {
  const p = await User.getPresence(userId);
  return p ? p.lastSeen : null;
}

// On boot there are no sockets: clear stale "online" flags from a crash/restart.
// (Remove this if you ever run more than one instance.)
Promise.resolve()
  .then(() => User.resetAllPresence())
  .catch((err) => console.error('presence reset failed:', err.message));

module.exports = { setOnline, setOffline, isOnline, onlineIds, getLastSeen };