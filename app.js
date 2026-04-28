// app.js - exemplo mínimo Express
const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

app.use(express.json());

app.post('/github/webhook', (req, res) => {
  console.log('Recebeu webhook:', req.headers['x-github-event']);
  res.status(200).send('ok');
});

app.get('/', (req, res) => res.send('ok'));

app.listen(port, () => console.log(`Server rodando na porta ${port}`));
