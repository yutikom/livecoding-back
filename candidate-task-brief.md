# Live Coding Session — Full Stack Team Lead
## Automat-IT | R&D Team

**Duration:** 60 minutes
**Format:** Design discussion → Backend → Frontend → Review
**Tools:** You may use any AI tools you normally use (Cursor, Claude, Copilot, etc.)

---

## Context

Automat-it is an AWS Premier Partner that manages AWS accounts for hundreds of
customers. Our internal platform **Albatross** processes billing data, tracks
costs, and helps FinOps analysts identify issues across thousands of AWS accounts.

One critical feature we need is **cost anomaly detection** — automatically
flagging days when an AWS account's spending on a particular service jumps
abnormally compared to its recent history.

## Your Task

You have a PostgreSQL database pre-seeded with **~90 days of daily cost data**
across 5 AWS accounts and 5 AWS services. There is **no existing anomaly
detection logic** — you need to design and implement it.

### What you need to deliver:

**1. Algorithm Design (discuss before coding)**

Walk us through your approach to detecting anomalies:
- What defines an "anomaly" in this context?
- What algorithm would you use and why?
- What edge cases should we consider?
- Design the database schema for storing detected anomalies

**2. Backend — NestJS Service + API**

- Implement your detection algorithm as a NestJS service
- `POST /api/anomalies/detect` — runs detection, stores results, returns summary
- `GET /api/anomalies` — returns detected anomalies with account info, supports filtering and pagination

**3. Frontend — React Dashboard**

- Table displaying detected anomalies (account, service, date, expected vs actual cost, deviation)
- Visual severity indicator (color-code by deviation magnitude)
- A button to trigger detection

---

## Environment Setup

### Prerequisites
- Docker & Docker Compose
- Node.js 20+
- Your preferred IDE with AI tools

### Repositories

Clone both repos before the session:

- **Backend (NestJS + TypeORM):** https://github.com/yutikom/livecoding-back
- **Frontend (React + TypeScript):** https://github.com/yutikom/livecoding-front

### Getting Started

```bash
# Clone repos
git clone https://github.com/yutikom/livecoding-back.git
git clone https://github.com/yutikom/livecoding-front.git

# Backend
cd livecoding-back
docker-compose up -d        # Start PostgreSQL
cp .env.example .env
npm install
npm run start:dev

# Frontend (in a separate terminal)
cd livecoding-front
npm install
npm run dev
```

The database is pre-seeded with data when the Docker container starts.
TypeORM entities for `aws_accounts` and `daily_costs` are already configured.

### Database Schema

```sql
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
```

The database contains 5 accounts and daily cost records for services like
Amazon EC2, S3, RDS, Lambda, and others. Explore the data to understand its
characteristics before implementing your solution.

### Sample Data

| account_name | customer_name | service | avg daily cost |
|---|---|---|---|
| prod-main | Acme Corp | Amazon EC2 | ~$150 |
| prod-main | Acme Corp | Amazon S3 | ~$45 |
| prod-data | Acme Corp | Amazon RDS | ~$85 |
| staging | BetaTech | Amazon EC2 | ~$120 |
| dev-sandbox | StartupXYZ | AWS Lambda | ~$12 |

*This is a rough overview — examine the actual data for patterns and variance.*

---

## Evaluation Focus

We value **thinking process over finished code.** Specifically:

- **How you approach the problem** — your design discussion matters more than lines of code
- **Edge case awareness** — real billing data is messy; we want to see how you handle that
- **Code quality** — TypeScript types, NestJS structure, clean separation of concerns
- **AI tool usage** — how effectively you prompt, review, and iterate on generated code
- **Product thinking** — do you consider the end user (a FinOps analyst) and their needs?

There is no single "correct" algorithm. We want to understand your reasoning
and see how you translate it into working code.

---

## Suggested Time Allocation

| Phase | Time | Focus |
|---|---|---|
| Design discussion | ~15 min | Algorithm approach, edge cases, schema design |
| Backend implementation | ~25 min | Detection service + REST API |
| Frontend | ~10 min | Anomaly table + detection trigger |
| Code review & discussion | ~10 min | Walk through your code, discuss improvements |

**Tip:** Don't spend too long perfecting one part. A working end-to-end
solution with a well-reasoned algorithm is better than a perfect backend
with no frontend.

---

Good luck! We're looking forward to seeing your approach.
