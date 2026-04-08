const express = require('express');

const app = express();

app.get('/', (req, res) => {
  res.send('wstaje je i znowu idzie spac no i bober');
});

app.listen(8080, () => {
  console.log('Listening on port 8080');
});
