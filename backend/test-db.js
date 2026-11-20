const pool = require('./db');

async function testConnection() {
    try {
        const [rows] = await pool.query(
            'SELECT COUNT(*) AS total FROM artists'
        );

        console.log('Database connected successfully!');
        console.log('Total artists:', rows[0].total);

    } catch (error) {
        console.error('Database connection failed:', error.message);
        process.exitCode = 1;

    } finally {
        await pool.end();
    }
}

testConnection();