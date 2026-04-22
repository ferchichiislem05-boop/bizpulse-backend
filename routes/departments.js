const express = require('express');
const pool    = require('../database/db');

const router = express.Router();

// GET /api/departments
router.get('/', async (_req, res) => {
  try {
    const { rows } = await pool.query(`
      SELECT
        id,
        name,
        budget,
        actual,
        headcount
      FROM departments
      ORDER BY id
    `);
    res.json(rows);
  } catch (err) {
    console.error('GET /api/departments error:', err.message);
    res.status(500).json({ error: 'Failed to fetch departments' });
  }
});

module.exports = router;
