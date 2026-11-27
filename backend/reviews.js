const express = require('express');
const pool = require('./db');
const router = express.Router({ mergeParams: true });

// Check that an id is a positive whole number
const validId = (v) => {
  const n = Number(v);
  return Number.isSafeInteger(n) && n > 0 ? n : null;
};

// Get all reviews and the average rating
// GET /api/artists/:id/reviews
router.get('/', async (req, res) => {
  try {
    const artistId = validId(req.params.id);
    if (!artistId) return res.status(400).json({ success: false, message: 'Invalid artist ID' });

    const [reviews] = await pool.query(`
      SELECT r.review_id, r.artist_id, r.user_id, r.rating, r.comment, r.created_at, u.full_name
      FROM reviews r
      JOIN users u ON u.user_id = r.user_id
      WHERE r.artist_id = ?
      ORDER BY r.created_at DESC, r.review_id DESC
    `, [artistId]);

    const avg = reviews.length
      ? Number((reviews.reduce((sum, item) => sum + Number(item.rating), 0) / reviews.length).toFixed(1))
      : null;

    res.json({ success: true, reviews, averageRating: avg, count: reviews.length });
  } catch (err) {
    console.error('Get reviews error:', err);
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

// Add a review (or update the old one from the same user)
// POST /api/artists/:id/reviews
router.post('/', async (req, res) => {
  try {
    const artistId = validId(req.params.id);
    const userId = validId(req.body.user_id);
    const rating = Number(req.body.rating);
    const comment = String(req.body.comment || '').trim() || null;

    if (!artistId) return res.status(400).json({ success: false, message: 'Invalid artist ID' });
    if (!userId) return res.status(401).json({ success: false, message: 'Please sign in to submit a review.' });
    if (!Number.isInteger(rating) || rating < 1 || rating > 5) {
      return res.status(400).json({ success: false, message: 'Rating must be between 1 and 5.' });
    }

    // One review per user per artist (UNIQUE key in schema.sql)
    await pool.query(`
      INSERT INTO reviews (artist_id, user_id, rating, comment)
      VALUES (?, ?, ?, ?)
      ON DUPLICATE KEY UPDATE rating = VALUES(rating), comment = VALUES(comment), created_at = CURRENT_TIMESTAMP
    `, [artistId, userId, rating, comment]);

    res.status(201).json({ success: true, message: 'Review saved.' });
  } catch (err) {
    console.error('Save review error:', err);
    res.status(500).json({ success: false, message: 'Server error' });
  }
});

module.exports = router;