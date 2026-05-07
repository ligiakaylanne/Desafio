# Wallet Manager

Application developed for the technical challenge.

The system allows managing users and their virtual wallets, including credits, debits and transaction history.

---

# Technologies

- Ruby on Rails
- PostgreSQL
- Ruby 3.2.2
- Rails 8
- JSON API

---

# Features

- List users
- Create users
- View user details
- Automatic wallet creation
- Credit wallet
- Debit wallet
- Prevent negative balance
- View wallet balance
- List wallet transactions
- Filter transactions by date range
- JSON API

---

# Setup

## Clone repository

```bash
git clone <repository-url>
```

## Install dependencies

```bash
bundle install
```

## Create database

```bash
rails db:create
rails db:migrate
```

## Start server

```bash
rails s
```

Application will run at:

```txt
http://localhost:3000
```

---

# API Endpoints

## Get wallet balance

```http
GET /api/users/:id/wallet/balance
```

Example response:

```json
{
  "balance": 100
}
```

---

## Get wallet entries

```http
GET /api/users/:id/wallet/entries
```

Filter by period:

```http
GET /api/users/:id/wallet/entries?start_date=2026-05-01&end_date=2026-05-31
```

---

## Create wallet entry

```http
POST /api/users/:id/wallet/entries
```

Body:

```json
{
  "amount": 100,
  "entry_type": "credit",
  "description": "Deposit"
}
```

---

# Business Rules

- Every user automatically receives a wallet
- Wallet balance is calculated dynamically
- Debits greater than balance are not allowed

---

# Author

Lígia Kaylanne