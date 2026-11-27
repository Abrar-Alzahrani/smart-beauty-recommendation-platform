const express = require('express');
const pool = require('./db');

const router = express.Router();

// Turns a database image path into a /images/... URL
function imageUrl(path) {
  if (!path) return null;

  const prefix = 'Smart Beauty -Artist Profoilo/';
  const clean = path.startsWith(prefix)
    ? path.slice(prefix.length)
    : path;

  return '/images/' + clean
    .split('/')
    .map(encodeURIComponent)
    .join('/');
}

// Check that an id is a positive whole number
function validId(value) {
  const id = Number(value);
  return Number.isSafeInteger(id) && id > 0 ? id : null;
}

// Adds image URL and locations to an artist
function formatArtist(artist, locations = []) {
  return {
    ...artist,
    profile_image_url: imageUrl(artist.profile_image),
    locations
  };
}

// GET /api/artists
router.get('/', async (req, res) => {
  try {
    const {
      search,
      service,
      area,
      home_service,
      max_price
    } = req.query;

    const conditions = [];
    const params = [];

    // Filter: search by name
    if (search) {
      conditions.push('a.full_name LIKE ?');
      params.push(`%${search}%`);
    }

    // Filter: service (makeup / hair / both)
    if (service) {
      if (!['makeup', 'hair', 'both'].includes(service)) {
        return res.status(400).json({
          success: false,
          message: 'Invalid service'
        });
      }

      if (service !== 'both') {
        conditions.push(
          "(a.service_category = ? OR a.service_category = 'both')"
        );
        params.push(service);
      } else {
        conditions.push("a.service_category = 'both'");
      }
    }

    // Filter: area (north / central / south)
    if (area) {
      if (!['north', 'central', 'south'].includes(area)) {
        return res.status(400).json({
          success: false,
          message: 'Invalid area'
        });
      }

      conditions.push(`
        EXISTS (
          SELECT 1
          FROM artist_locations al
          WHERE al.artist_id = a.artist_id
          AND al.area_code = ?
        )
      `);
      params.push(area);
    }

    // Filter: artist comes to the client home
    if (home_service !== undefined) {
      if (!['true', 'false'].includes(home_service)) {
        return res.status(400).json({
          success: false,
          message: 'Invalid home_service'
        });
      }

      conditions.push(`
        ${home_service === 'true' ? '' : 'NOT'} EXISTS (
          SELECT 1
          FROM artist_locations al
          WHERE al.artist_id = a.artist_id
          AND al.location_type = 'client_home'
          ${area ? 'AND al.area_code = ?' : ''}
        )
      `);

      if (area) params.push(area);
    }

    // Filter: maximum starting price
    if (max_price !== undefined) {
      const price = Number(max_price);

      if (!Number.isFinite(price) || price < 0) {
        return res.status(400).json({
          success: false,
          message: 'Invalid max_price'
        });
      }

      conditions.push('a.min_regular_price <= ?');
      params.push(price);
    }

    const where = conditions.length
      ? 'WHERE ' + conditions.join(' AND ')
      : '';

    // Main query: artists with profile image
    const [artists] = await pool.query(`
      SELECT
        a.artist_id,
        a.full_name,
        a.service_category,
        a.min_regular_price,
        a.max_regular_price,
        a.bridal_price_start,
        a.salon_name,
        a.portfolio_url,
        (
          SELECT ai.image_url
          FROM artist_images ai
          WHERE ai.artist_id = a.artist_id
          AND ai.is_profile_avatar = 1
          ORDER BY ai.image_id ASC
          LIMIT 1
        ) AS profile_image
      FROM artists a
      ${where}
      ORDER BY a.artist_id ASC
    `, params);

    // Load locations for all artists in one query
    let locationsByArtist = new Map();
    if (artists.length > 0) {
      const artistIds = artists.map(a => a.artist_id);
      const placeholders = artistIds.map(() => '?').join(',');
      const [allLocations] = await pool.query(`
        SELECT id, artist_id, location_type, area_code
        FROM artist_locations
        WHERE artist_id IN (${placeholders})
        ORDER BY id ASC
      `, artistIds);

      for (const loc of allLocations) {
        if (!locationsByArtist.has(loc.artist_id)) {
          locationsByArtist.set(loc.artist_id, []);
        }
        locationsByArtist.get(loc.artist_id).push({
          id: loc.id,
          location_type: loc.location_type,
          area_code: loc.area_code
        });
      }
    }

    res.json({
      success: true,
      count: artists.length,
      artists: artists.map(a => formatArtist(a, locationsByArtist.get(a.artist_id) || []))
    });

  } catch (error) {
    console.error('Artists error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
});

// Get one artist with images and locations
// GET /api/artists/:id
router.get('/:id', async (req, res) => {
  try {
    const id = validId(req.params.id);

    if (!id) {
      return res.status(400).json({
        success: false,
        message: 'Invalid artist ID'
      });
    }

    const [artists] = await pool.query(`
      SELECT
        artist_id,
        full_name,
        whatsapp_number,
        service_category,
        service_tags,
        min_regular_price,
        max_regular_price,
        bridal_price_start,
        salon_name,
        portfolio_url
      FROM artists
      WHERE artist_id = ?
    `, [id]);

    if (artists.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Artist not found'
      });
    }

    const [images] = await pool.query(`
      SELECT image_id, image_url,
             is_profile_avatar, sort_order
      FROM artist_images
      WHERE artist_id = ?
      ORDER BY sort_order, image_id
    `, [id]);

    const [locations] = await pool.query(`
      SELECT id, location_type, area_code
      FROM artist_locations
      WHERE artist_id = ?
      ORDER BY id
    `, [id]);

    res.json({
      success: true,
      artist: {
        ...artists[0],
        images: images.map(img => ({
          ...img,
          image_url_full: imageUrl(img.image_url)
        })),
        locations
      }
    });

  } catch (error) {
    console.error('Artist details error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
});

module.exports = router;