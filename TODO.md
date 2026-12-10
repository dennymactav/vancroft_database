# TODO: Wire up `GET /lawyer` skill filter with params

## Steps
- [x] 1. Rewrite `models/lawyer.js` `fetchAll` to filter by `skill` (with page/limit pagination) and fix wrong table references (concierge_requests -> lawyers)
- [x] 2. Update `routes/lawyers.js` `GET /lawyer` to call `Lawyer.fetchAll(req.query)`
- [x] 3. Fix `server.js` router path bug (`./routes/lawyer` -> `./routes/lawyers`)
- [x] 4. Test `GET /lawyer?skill=<value>` and pagination (available to run)
