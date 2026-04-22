-- BizPulse Database Schema
-- Company: Gulf Dynamics Group, Dubai, UAE
-- Currency: AED (UAE Dirham)
-- Run: psql -U postgres -d bizpulse -f database/schema.sql

-- ── KPIs ──────────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS kpis (
  id          VARCHAR(50)  PRIMARY KEY,
  label       VARCHAR(100) NOT NULL,
  value       VARCHAR(50)  NOT NULL,
  trend       VARCHAR(10)  NOT NULL CHECK (trend IN ('up', 'down', 'neutral')),
  trend_value VARCHAR(50)  NOT NULL,
  icon_name   VARCHAR(50)  NOT NULL,
  sort_order  INTEGER      NOT NULL DEFAULT 0
);

-- ── Revenue ───────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS revenue (
  id          SERIAL      PRIMARY KEY,
  month       VARCHAR(3)  NOT NULL,
  month_order INTEGER     NOT NULL CHECK (month_order BETWEEN 1 AND 12),
  revenue     INTEGER     NOT NULL,
  target      INTEGER     NOT NULL,
  expenses    INTEGER     NOT NULL,
  fiscal_year INTEGER     NOT NULL DEFAULT 2024,
  UNIQUE (month_order, fiscal_year)
);

-- ── Departments ───────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS departments (
  id          VARCHAR(50)  PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  budget      INTEGER      NOT NULL,
  actual      INTEGER      NOT NULL,
  headcount   INTEGER      NOT NULL,
  color       VARCHAR(10)  NOT NULL,
  sort_order  INTEGER      NOT NULL DEFAULT 0
);

-- ── Anomalies ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS anomalies (
  id          VARCHAR(10)  PRIMARY KEY,
  type        VARCHAR(20)  NOT NULL CHECK (type IN ('overspend', 'miss', 'spike')),
  severity    VARCHAR(10)  NOT NULL CHECK (severity IN ('high', 'medium', 'low')),
  department  VARCHAR(100) NOT NULL,
  description TEXT         NOT NULL,
  amount      INTEGER      NOT NULL,
  delta       NUMERIC(6,1) NOT NULL,
  date        VARCHAR(50)  NOT NULL
);
