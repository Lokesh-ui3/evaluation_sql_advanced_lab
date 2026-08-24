-- Seed data for PostgreSQL & MySQL Analytics Lab

DROP TABLE IF EXISTS subscriptions;
CREATE TABLE subscriptions (
    id INTEGER PRIMARY KEY,
    user_id INTEGER,
    plan_name TEXT,
    monthly_amount REAL,
    status TEXT,
    start_date TEXT
);

INSERT INTO subscriptions VALUES (1, 101, 'Enterprise', 1000.0, 'ACTIVE', '2023-01-01');
INSERT INTO subscriptions VALUES (2, 102, 'Enterprise', 1000.0, 'ACTIVE', '2023-01-15');
INSERT INTO subscriptions VALUES (3, 103, 'Pro', 100.0, 'ACTIVE', '2023-02-01');
INSERT INTO subscriptions VALUES (4, 104, 'Pro', 100.0, 'ACTIVE', '2023-02-10');
INSERT INTO subscriptions VALUES (5, 105, 'Free', 0.0, 'ACTIVE', '2023-03-01');
INSERT INTO subscriptions VALUES (6, 106, 'Pro', 100.0, 'CANCELLED', '2023-01-05');
INSERT INTO subscriptions VALUES (7, 107, 'Enterprise', 1000.0, 'CANCELLED', '2023-01-20');
INSERT INTO subscriptions VALUES (8, 108, 'Pro', 100.0, 'ACTIVE', '2023-03-15');

DROP TABLE IF EXISTS payments;
CREATE TABLE payments (
    id INTEGER PRIMARY KEY,
    subscription_id INTEGER,
    amount REAL,
    payment_status TEXT,
    payment_date TEXT
);

INSERT INTO payments VALUES (1, 1, 1000.0, 'SUCCESS', '2023-01-01');
INSERT INTO payments VALUES (2, 1, 1000.0, 'SUCCESS', '2023-02-01');
INSERT INTO payments VALUES (3, 1, 1000.0, 'SUCCESS', '2023-03-01');
INSERT INTO payments VALUES (4, 2, 1000.0, 'SUCCESS', '2023-01-15');
INSERT INTO payments VALUES (5, 2, 1000.0, 'FAILED', '2023-02-15');
INSERT INTO payments VALUES (6, 3, 100.0, 'SUCCESS', '2023-02-01');
INSERT INTO payments VALUES (7, 3, 100.0, 'SUCCESS', '2023-03-01');
INSERT INTO payments VALUES (8, 8, 100.0, 'FAILED', '2023-03-15');

DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts (
    id INTEGER PRIMARY KEY,
    account_number TEXT,
    balance REAL,
    tier TEXT,
    created_at TEXT
);

INSERT INTO accounts VALUES (1, 'ACC-1001', 50000.0, 'PLATINUM', '2023-01-01');
INSERT INTO accounts VALUES (2, 'ACC-1002', 12000.0, 'GOLD', '2023-01-05');
INSERT INTO accounts VALUES (3, 'ACC-1003', 3500.0, 'SILVER', '2023-01-10');
INSERT INTO accounts VALUES (4, 'ACC-1004', 85000.0, 'PLATINUM', '2023-01-12');

DROP TABLE IF EXISTS audit_logs;
CREATE TABLE audit_logs (
    id INTEGER PRIMARY KEY,
    account_id INTEGER,
    action TEXT,
    performed_at TEXT,
    status_code INTEGER
);

INSERT INTO audit_logs VALUES (1, 1, 'TRANSFER', '2023-01-02', 200);
INSERT INTO audit_logs VALUES (2, 1, 'WITHDRAW', '2023-01-03', 400);
INSERT INTO audit_logs VALUES (3, 1, 'WITHDRAW', '2023-01-04', 403);
INSERT INTO audit_logs VALUES (4, 1, 'TRANSFER', '2023-01-05', 500);
INSERT INTO audit_logs VALUES (5, 2, 'LOGIN', '2023-01-06', 200);
INSERT INTO audit_logs VALUES (6, 2, 'TRANSFER', '2023-01-07', 400);
INSERT INTO audit_logs VALUES (7, 3, 'LOGIN', '2023-01-08', 200);
INSERT INTO audit_logs VALUES (8, 4, 'WITHDRAW', '2023-01-09', 400);
INSERT INTO audit_logs VALUES (9, 4, 'TRANSFER', '2023-01-10', 400);
INSERT INTO audit_logs VALUES (10, 4, 'UPDATE_PROFILE', '2023-01-11', 401);
