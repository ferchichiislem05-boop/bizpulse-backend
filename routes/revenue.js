const express = require('express');
const pool    = require('../database/db');

const router = express.Router();

// GET /api/revenue
router.get('/', async (_req, res) => {
  try {
    const { rows } = await pool.query(`
      SELECT
        id,
        month,
        revenue,
        target,
        expenses
      FROM revenue_monthly
      ORDER BY id
    `);
    res.json(rows);
  } catch (err) {
    console.error('GET /api/revenue error:', err.message);
    res.status(500).json({ error: 'Failed to fetch revenue data' });
  }
});

module.exports = router;
