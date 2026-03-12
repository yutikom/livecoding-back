-- ============================================================
-- Seed: AWS Cost Anomaly Detection
-- ============================================================

DROP TABLE IF EXISTS daily_costs CASCADE;
DROP TABLE IF EXISTS aws_accounts CASCADE;

-- ============================================================
-- Schema
-- ============================================================

CREATE TABLE aws_accounts (
  id SERIAL PRIMARY KEY,
  account_id VARCHAR(12) NOT NULL UNIQUE,
  account_name VARCHAR(255) NOT NULL,
  customer_name VARCHAR(255) NOT NULL
);

CREATE TABLE daily_costs (
  id SERIAL PRIMARY KEY,
  aws_account_id INTEGER REFERENCES aws_accounts(id),
  date DATE NOT NULL,
  service VARCHAR(255) NOT NULL,
  cost NUMERIC(12,2) NOT NULL,
  UNIQUE(aws_account_id, date, service)
);

-- NOTE: There is NO anomalies table — you must design this as part of the task.

-- ============================================================
-- Accounts
-- ============================================================

INSERT INTO aws_accounts (account_id, account_name, customer_name) VALUES
  ('111122223333', 'prod-main',    'Acme Corp'),
  ('222233334444', 'prod-data',    'Acme Corp'),
  ('333344445555', 'staging',      'BetaTech'),
  ('444455556666', 'prod-eu-west', 'CloudNine Ltd'),
  ('555566667777', 'dev-sandbox',  'StartupXYZ');

-- ============================================================
-- Daily cost data (~90 days per account per service)
-- ============================================================

-- Account 1: Acme Corp / prod-main — EC2
INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 1, (CURRENT_DATE - 90 + d)::date, 'Amazon EC2',
  CASE
    WHEN d = 75 THEN 950.00 + (random() * 50)::numeric(12,2)
    ELSE (145 + random() * 15)::numeric(12,2)
  END
FROM generate_series(1, 90) AS d;

-- Account 1: S3
INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 1, (CURRENT_DATE - 90 + d)::date, 'Amazon S3',
  (42 + random() * 8)::numeric(12,2)
FROM generate_series(1, 90) AS d;

-- Account 1: RDS
INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 1, (CURRENT_DATE - 90 + d)::date, 'Amazon RDS',
  (80 + random() * 12)::numeric(12,2)
FROM generate_series(1, 90) AS d;

-- Account 1: Lambda
INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 1, (CURRENT_DATE - 90 + d)::date, 'AWS Lambda',
  (10 + random() * 4)::numeric(12,2)
FROM generate_series(1, 90) AS d;

-- Account 1: SageMaker
INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 1, (CURRENT_DATE - 90 + d)::date, 'Amazon SageMaker',
  CASE
    WHEN d >= 80 THEN (480 + random() * 50)::numeric(12,2)
    ELSE 0.00
  END
FROM generate_series(1, 90) AS d;

-- ============================================================
-- Account 2: Acme Corp / prod-data
-- ============================================================

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 2, (CURRENT_DATE - 90 + d)::date, 'Amazon EC2',
  (140 + random() * 20)::numeric(12,2)
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 2, (CURRENT_DATE - 90 + d)::date, 'Amazon S3',
  CASE
    WHEN d < 60  THEN (44 + random() * 6)::numeric(12,2)
    WHEN d = 60  THEN (55 + random() * 3)::numeric(12,2)
    WHEN d = 61  THEN (66 + random() * 3)::numeric(12,2)
    WHEN d = 62  THEN (80 + random() * 3)::numeric(12,2)
    WHEN d = 63  THEN (96 + random() * 3)::numeric(12,2)
    WHEN d = 64  THEN (115 + random() * 5)::numeric(12,2)
    WHEN d = 65  THEN (138 + random() * 5)::numeric(12,2)
    ELSE (135 + random() * 10)::numeric(12,2)
  END
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 2, (CURRENT_DATE - 90 + d)::date, 'Amazon RDS',
  (82 + random() * 10)::numeric(12,2)
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 2, (CURRENT_DATE - 90 + d)::date, 'AWS Lambda',
  (12 * (0.6 + random() * 0.8))::numeric(12,2)
FROM generate_series(1, 90) AS d;

-- ============================================================
-- Account 3: BetaTech / staging
-- ============================================================

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 3, day::date, s.service,
  CASE
    WHEN EXTRACT(DOW FROM day) IN (0, 6)
      THEN (s.base * 0.6 + random() * s.base * 0.05)::numeric(12,2)
      ELSE (s.base + random() * s.base * 0.1)::numeric(12,2)
  END
FROM generate_series(CURRENT_DATE - 89, CURRENT_DATE, '1 day') AS day
CROSS JOIN (VALUES
  ('Amazon EC2',   120.00),
  ('Amazon S3',     30.00),
  ('Amazon RDS',    65.00),
  ('AWS Lambda',     8.00)
) AS s(service, base);

-- ============================================================
-- Account 4: CloudNine Ltd / prod-eu-west
-- ============================================================

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 4, (CURRENT_DATE - 90 + d)::date, 'Amazon EC2',
  (160 + random() * 15)::numeric(12,2)
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 4, (CURRENT_DATE - 90 + d)::date, 'Amazon S3',
  (50 + random() * 8)::numeric(12,2)
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 4, (CURRENT_DATE - 90 + d)::date, 'Amazon RDS',
  (90 + random() * 10)::numeric(12,2)
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 4, (CURRENT_DATE - 90 + d)::date, 'Amazon CloudFront',
  (22 + random() * 6)::numeric(12,2)
FROM generate_series(45, 90) AS d;

-- ============================================================
-- Account 5: StartupXYZ / dev-sandbox
-- ============================================================

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 5, (CURRENT_DATE - 90 + d)::date, 'Amazon EC2',
  (55 + random() * 10)::numeric(12,2)
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 5, (CURRENT_DATE - 90 + d)::date, 'Amazon S3',
  (15 + random() * 5)::numeric(12,2)
FROM generate_series(1, 90) AS d;

INSERT INTO daily_costs (aws_account_id, date, service, cost)
SELECT 5, (CURRENT_DATE - 90 + d)::date, 'AWS Lambda',
  CASE
    WHEN d = 50 THEN (90 + random() * 15)::numeric(12,2)
    ELSE (10 + random() * 4)::numeric(12,2)
  END
FROM generate_series(1, 90) AS d;

-- ============================================================
-- Indexes
-- ============================================================

CREATE INDEX idx_daily_costs_account_date ON daily_costs(aws_account_id, date);
CREATE INDEX idx_daily_costs_account_service_date ON daily_costs(aws_account_id, service, date);
