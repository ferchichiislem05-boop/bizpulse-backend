-- BizPulse Seed Data
-- Company: Gulf Dynamics Group, Dubai, UAE
-- Fiscal Year: 2024 | Currency: AED
-- Run: psql -U postgres -d bizpulse -f database/seed.sql

-- Clear existing data (order respects no FK constraints, but safe to truncate all)
TRUNCATE TABLE anomalies, departments, revenue, kpis RESTART IDENTITY;

-- ── KPIs ──────────────────────────────────────────────────────────────────────
INSERT INTO kpis (id, label, value, trend, trend_value, icon_name, sort_order) VALUES
  ('revenue',   'Total Revenue YTD',      'AED 63.96M', 'up', '+12.4%',    'DollarSign', 1),
  ('margin',    'Gross Operating Margin', '33.3%',      'up', '+2.1 pp',   'Percent',    2),
  ('clients',   'Active Clients',         '142',        'up', '+8 clients', 'Users',     3),
  ('headcount', 'Total Headcount',        '487',        'up', '+23 hires', 'UserCheck',  4);

-- ── Revenue — FY 2024 (all amounts in AED) ────────────────────────────────────
INSERT INTO revenue (month, month_order, revenue, target, expenses, fiscal_year) VALUES
  ('Jan',  1,  4200000,  4800000, 2940000, 2024),
  ('Feb',  2,  4850000,  5000000, 3250000, 2024),
  ('Mar',  3,  5620000,  5400000, 3710000, 2024),
  ('Apr',  4,  5890000,  5600000, 3830000, 2024),
  ('May',  5,  6140000,  5800000, 3930000, 2024),
  ('Jun',  6,  4320000,  5500000, 3110000, 2024),
  ('Jul',  7,  3980000,  5200000, 2940000, 2024),
  ('Aug',  8,  4150000,  4800000, 2960000, 2024),
  ('Sep',  9,  5740000,  5600000, 3770000, 2024),
  ('Oct', 10,  6280000,  6000000, 4010000, 2024),
  ('Nov', 11,  6850000,  6200000, 4350000, 2024),
  ('Dec', 12,  5940000,  6000000, 3870000, 2024);

-- ── Departments (all amounts in AED) ─────────────────────────────────────────
INSERT INTO departments (id, name, budget, actual, headcount, color, sort_order) VALUES
  ('sales',      'Sales',           8500000,  9200000,  82,  '#3B82F6', 1),
  ('marketing',  'Marketing',       4200000,  3850000,  34,  '#8B5CF6', 2),
  ('operations', 'Operations',      12000000, 11750000, 156, '#06B6D4', 3),
  ('technology', 'Technology',      6800000,  7420000,  94,  '#F59E0B', 4),
  ('hr',         'Human Resources', 5500000,  5180000,  121, '#10B981', 5);

-- ── Anomalies ─────────────────────────────────────────────────────────────────
INSERT INTO anomalies (id, type, severity, department, description, amount, delta, date) VALUES
  (
    'a1',
    'overspend',
    'high',
    'Technology',
    'Cloud infrastructure costs exceeded forecast by 34.2% in November. Unoptimised batch-processing jobs ran continuously on production-grade instances without auto-scaling limits, resulting in AED 618K in unbudgeted cloud spend.',
    618000,
    34.2,
    'Nov 2024'
  ),
  (
    'a2',
    'overspend',
    'medium',
    'Sales',
    'Q4 commission payouts exceeded the approved pool by 28.1% following an exceptional deal-closing sprint. Three enterprise contracts closed simultaneously in October, triggering a multi-tier accelerator payout not fully provisioned in the Q4 budget.',
    700000,
    28.1,
    'Oct–Nov 2024'
  ),
  (
    'a3',
    'miss',
    'medium',
    'Marketing',
    'Summer digital campaign ROI fell 22.5% below the quarterly KPI threshold during June–July. Audience conversion rates on paid channels dropped sharply, attributed to reduced engagement during peak UAE summer travel and a competitive bid environment.',
    350000,
    -22.5,
    'Jun–Jul 2024'
  );
