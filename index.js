const express = require('express');
const app = express();
const PORT = 2000;
app.get('/', (req, res) => {
  res.send('Hello World!');
});

app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});

app._router.stack
  .filter(r => r.route || r.name === 'router')
  .forEach(r => {
    if (r.route) console.log(Object.keys(r.route.methods), r.route.path);
    else console.log('router mounted at', r.regexp);
  });