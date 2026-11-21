
require('dotenv').config();

const express = require('express');
const cors = require('cors');
const path = require('path');

const pool = require('./db');
const artistsRoutes = require('./artists');

const app = express();
const PORT = Number(process.env.PORT) || 3000;

app.use(cors());
app.use(express.json());

// Serve artist images
app.use(
  '/images',
  express.static(
    path.join(__dirname, 'Smart Beauty -Artist Profoilo')
  )
);

// API routes
app.use('/api/artists', artistsRoutes);

// Health check
app.get('/api/health', async (req, res) => {
  try {
    await pool.query('SELECT 1');

    res.json({
      success: true,
      message: 'Backend and database are running'
    });
  } catch (error) {
    res.status(503).json({
      success: false,
      message: 'Database unavailable'
    });
  }
});

// Unknown API route
app.use('/api', (req, res) => {
  res.status(404).json({
    success: false,
    message: 'API route not found'
  });
});

app.listen(PORT, () => {
  console.log(`Smart Beauty Backend running on port ${PORT}`);
});
  