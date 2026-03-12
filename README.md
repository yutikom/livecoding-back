# AWS Cost Anomaly Detection — Backend

NestJS backend for the AWS Cost Anomaly Detection live coding task.

## Prerequisites

- Node.js 18+
- Docker & Docker Compose

## Quick Start

### 1. Start the database

```bash
docker compose up -d
```

This starts PostgreSQL 15 and automatically seeds it with the `daily_costs` schema and ~90 days of billing data across 5 AWS accounts and multiple services.

### 2. Configure environment

```bash
cp .env.example .env
```

Default values work out of the box with the Docker Compose setup.

### 3. Install dependencies

```bash
npm install
```

### 4. Run the server

```bash
npm run start:dev
```

The API will be available at `http://localhost:3000/api`.

## Project Structure

```
src/
├── main.ts                          # App bootstrap with global prefix /api
├── app.module.ts                    # Root module
├── database/
│   ├── database.module.ts           # TypeORM configuration
│   └── entities/
│       ├── aws-account.entity.ts    # AwsAccount entity
│       └── daily-cost.entity.ts     # DailyCost entity
└── anomalies/
    └── anomalies.module.ts          # Empty placeholder — implement here
```

## Database Schema

### `aws_accounts`

| Column        | Type         |
|---------------|--------------|
| id            | SERIAL PK    |
| account_id    | VARCHAR(12)  |
| account_name  | VARCHAR(255) |
| customer_name | VARCHAR(255) |

### `daily_costs`

| Column         | Type          |
|----------------|---------------|
| id             | SERIAL PK     |
| aws_account_id | FK → aws_accounts |
| date           | DATE          |
| service        | VARCHAR(255)  |
| cost           | NUMERIC(12,2) |

There is **no anomalies table** — you must design the schema as part of the task.
