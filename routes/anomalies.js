const express = require('express');
const pool    = require('../database/db');

const router = express.Router();

// GET /api/anomalies
// Optional query param: ?severity=high
router.get('/', async (req, res) => {
  const { severity } = req.query;

  try {
    const params = [];
    let where    = '';

    if (severity) {
      params.push(severity);
      where = 'WHERE severity = $1';
    }

    const { rows } = await pool.query(`
      SELECT
        id,
        month,
        department,
        type,
        severity,
        delta,
        amount,
        message
      FROM anomalies
      ${where}
      ORDER BY
        CASE severity
          WHEN 'high'   THEN 1
          WHEN 'medium' THEN 2
          WHEN 'low'    THEN 3
        END,
        amount DESC
    `, params);

    res.json(rows);
  } catch (err) {
    console.error('GET /api/anomalies error:', err.message);
    res.status(500).json({ error: 'Failed to fetch anomalies' });
  }
});

module.exports = router;
