const express = require('express');
const pool    = require('../database/db');

const router = express.Router();

// GET /api/kpis
router.get('/', async (_req, res) => {
  try {
    const { rows } = await pool.query(`
      SELECT
        id,
        label,
        value,
        trend,
        icon,
        up
      FROM kpis
      ORDER BY id
    `);
    res.json(rows);
  } catch (err) {
    console.error('GET /api/kpis error:', err.message);
    res.status(500).json({ error: 'Failed to fetch KPIs' });
  }
});

module.exports = router;
