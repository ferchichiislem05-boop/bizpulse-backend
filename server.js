require('dotenv').config();

const express = require('express');
const cors    = require('cors');

const kpisRouter        = require('./routes/kpis');
const revenueRouter     = require('./routes/revenue');
const departmentsRouter = require('./routes/departments');
const anomaliesRouter   = require('./routes/anomalies');

const app  = express();
const PORT = process.env.PORT || 3001;

// ── Middleware ────────────────────────────────────────────────────────────────
app.use(cors());
app.use(express.json());

// ── Health check ──────────────────────────────────────────────────────────────
app.get('/health', (_req, res) => {
  res.json({
    status:    'ok',
    service:   'BizPulse API',
    company:   'Gulf Dynamics Group',
    timestamp: new Date().toISOString(),
  });
});

// ── API routes ────────────────────────────────────────────────────────────────
app.use('/api/kpis',        kpisRouter);
app.use('/api/revenue',     revenueRouter);
app.use('/api/departments', departmentsRouter);
app.use('/api/anomalies',   anomaliesRouter);

// ── 404 catch-all ─────────────────────────────────────────────────────────────
app.use((_req, res) => {
  res.status(404).json({ error: 'Route not found' });
});

// ── Start ─────────────────────────────────────────────────────────────────────
app.listen(PORT, () => {
  console.log(`BizPulse API  →  http://localhost:${PORT}`);
  console.log(`Health check  →  http://localhost:${PORT}/health`);
});
