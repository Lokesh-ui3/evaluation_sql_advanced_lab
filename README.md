# FinTech & SaaS Analytics SQL Lab (PostgreSQL & MySQL)

This lab evaluates practical query skills on relational databases using real-world FinTech & SaaS scenarios.

## Schema
- `subscriptions` (id, user_id, plan_name, monthly_amount, status, start_date)
- `payments` (id, subscription_id, amount, payment_status, payment_date)
- `accounts` (id, account_number, balance, tier, created_at)
- `audit_logs` (id, account_id, action, performed_at, status_code)

## Seeding
```bash
sqlite3 lab.db < seed.sql
```
