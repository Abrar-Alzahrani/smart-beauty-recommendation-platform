// Load settings from .env
require('dotenv').config();

const express = require('express');
const cors = require('cors');
const path = require('path');

// Database connection and route files
const pool = require('./db');
const artistsRoutes = require('./artists');
const authRoutes = require('./auth');
const reviewsRoutes = require('./reviews');

const app = express();
const PORT = Number(process.env.PORT) || 3000;

// Allow requests from other origins
app.use(cors());
// Read JSON request bodies
app.use(express.json());

// Serve artist images from inside the backend directory
const imagesDir = path.join(__dirname, 'Smart Beauty -Artist Profoilo');
console.log('Serving images from:', imagesDir);
app.use('/images', express.static(imagesDir));

// API routes: artists, auth (login/register), reviews
app.use('/api/artists', artistsRoutes);
app.use('/api/auth', authRoutes);
app.use('/api/artists/:id/reviews', reviewsRoutes);

// Health check: tests the database connection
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

// Serve frontend files and default home page
const frontendDir = path.join(__dirname, '..', 'frontend');
app.use(express.static(frontendDir));

app.get('/', (req, res) => {
  res.sendFile(path.join(frontendDir, 'home.html'));
});

// Start the server
app.listen(PORT, () => {
  console.log(`Smart Beauty Backend running on port ${PORT}`);
});