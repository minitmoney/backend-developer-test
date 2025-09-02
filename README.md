# Minit Money – Practical Senior Backend Developer Test

## Project Brief

You are tasked with building a simplified backend for a money transfer platform like Minit Money. It should include:

• User registration and login using JWT

• Transaction creation and retrieval

• Send money flow with mock exchange rates

## Technical Requirements

1. User Authentication (JWT-based)

   • POST /auth/register

   • POST /auth/login

   • JWT should include a session ID and expire in 15 mins

   • Implement refresh token flow

2. Send Money Transaction APIs

   • POST /transactions

   • Requires JWT

   • Payload: amount, recipient, currency

   • Mock exchange rate: ZAR -> USD = 0.055, ZAR -> KES = 7.1

   • Store net/gross amounts, fees (flat + % based)

   • GET /transactions

   • Authenticated route

   • Filter by currency, date, and amount range

## Database (MySQL via Prisma)

Suggested Models:

```prisma
model User {
    id Int @id @default(autoincrement())
    email String @unique
    password String
    sessions Session[]
    createdAt DateTime @default(now())
    transactions Transaction[]
}

model Session {
    id Int @id @default(autoincrement())
    user User @relation(fields: [userId], references: [id])
    userId Int
    token String
    createdAt DateTime @default(now())
}

model Transaction {
    id Int @id @default(autoincrement())
    user User @relation(fields: [userId], references: [id])
    userId Int
    recipient String
    amount Float
    currency String
    exchangeRate Float
    fee Float
    netAmount Float
    createdAt DateTime @default(now())
}
```

## Expected Stack

Node.js (Express or Koa)

Prisma (MySQL)

JWT (access & refresh)

Dockerfile for local run

Basic tests (Jest or other)

Postman collection or Insomnia file

## Bonus Points

• Role-based access control (optional)

• Swagger/OpenAPI documentation

• Pagination on GET endpoints

• Rate limiting

• Docker Compose file with MySQL container

## Submission Instructions

• Push to a public GitHub repo

• Include a README with setup steps

• Include sample .env.example

• Include SQL seed or migration
