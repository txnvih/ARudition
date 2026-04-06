const express = require('express');
const mysql = require('mysql2');
const bodyParser = require('body-parser');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(bodyParser.json());

const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: 'mysql', 
    database: 'arudition'
  });
  

db.connect((err) => {
  if (err) console.error('MySQL connection error:', err);
  else console.log('Connected to MySQL');
});

app.post('/signup', (req, res) => {
  const { username, email, password } = req.body;
  const sql = 'INSERT INTO users (username, email, password) VALUES (?, ?, ?)';
  db.query(sql, [username, email, password], (err, result) => {
    if (err) res.status(500).send({ message: 'Signup error' });
    else res.status(201).send({ message: 'User registered' });
  });
});

app.post('/login', (req, res) => {
  const { email, password } = req.body;
  const sql = 'SELECT * FROM users WHERE email = ? AND password = ?';
  db.query(sql, [email, password], (err, results) => {
    if (err) res.status(500).send({ message: 'Login error' });
    else if (results.length > 0) res.status(200).send({ message: 'Login successful' });
    else res.status(401).send({ message: 'Invalid credentials' });
  });
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Server running at http://192.168.0.100:${PORT}`);
});