const crypto = require('crypto');
const express = require('express');
const pool = require('./db');
const router = express.Router();

// Password hashing (scrypt with a random salt)
const hash = (pw) => {
  const salt = crypto.randomBytes(8).toString('hex');
  return `${salt}:${crypto.scryptSync(pw, salt, 32).toString('hex')}`;
};

// Check a password against the saved hash
const checkHash = (pw, saved) => {
  const [salt, key] = String(saved || '').split(':');
  if (!salt || !key) return false;
  const a = Buffer.from(key, 'hex');
  const b = crypto.scryptSync(pw, salt, 32);
  return a.length === b.length && crypto.timingSafeEqual(a, b);
};

// POST /api/auth/register: create a new user
router.post('/register', async (req, res) => {
  try {
    const fullName = (req.body.fullname || req.body.full_name || '').trim();
    const email = (req.body.email || '').trim().toLowerCase();
    const password = String(req.body.password || '');
    if (!fullName || !email || !password) {
      return res.status(400).json({ success: false, message: 'All fields are required.' });
    }
    // Stop if the email is already used
    const [exists] = await pool.query('SELECT user_id FROM users WHERE email = ?', [email]);
    if (exists.length) {
      return res.status(409).json({ success: false, message: 'Email already registered.' });
    }
    const [r] = await pool.query(
      'INSERT INTO users (full_name, email, password_hash) VALUES (?, ?, ?)',
      [fullName, email, hash(password)]
    );
    res.status(201).json({ success: true, user: { user_id: r.insertId, full_name: fullName, email } });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// POST /api/auth/login: check email and password
router.post('/login', async (req, res) => {
  try {
    const email = (req.body.email || '').trim().toLowerCase();
    const password = String(req.body.password || '');
    const [rows] = await pool.query('SELECT * FROM users WHERE email = ?', [email]);
    if (!rows.length || !checkHash(password, rows[0].password_hash)) {
      return res.status(401).json({ success: false, message: 'Wrong email or password.' });
    }
    res.json({ success: true, user: { user_id: rows[0].user_id, full_name: rows[0].full_name, email: rows[0].email } });
  } catch (err) {
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

module.exports = router;