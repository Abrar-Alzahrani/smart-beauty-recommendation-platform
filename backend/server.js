require('dotenv').config();

const express = require('express');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Test route
app.get('/api/health', (req, res) => {
    res.status(200).json({
        success: true,
        message: 'Smart Beauty Backend is running!'
    });
});

// Start server
app.listen(PORT, () => {
    console.log(`Smart Beauty Backend running on port ${PORT}`);
});