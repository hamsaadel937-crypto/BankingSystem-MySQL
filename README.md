# BankingSystem-MySQL
This project demonstrates my ability to design and implement relational databases with ERD mapping and SQL queries for a banking system."*
# Banking System Database Project

## 📌 Overview
This project implements a **Banking System** using MySQL.  
It includes tables for **Customers, Accounts, Transactions, Loans, and Payments** with proper relationships and constraints.

## 🗂️ Database Schema
- **Customer**: Stores customer details.
- **Account**: Linked to customers, tracks account type and balance.
- **Transaction**: Records deposits and withdrawals for accounts.
- **Loan**: Represents loans taken by customers.
- **Payment**: Tracks payments made towards loans.

## 🔗 ERD Mapping
The ERD diagram shows the relationships:
- Customer ↔ Account (One-to-Many)
- Account ↔ Transaction (One-to-Many)
- Customer ↔ Loan (One-to-Many)
- Loan ↔ Payment (One-to-Many)

![ERD Diagram](ERD.png)

## 📊 Sample Queries
- Get customer balances.
- List transactions per account.
- Calculate total payments per loan.
- Create views for aggregated balances.

## 🚀 How to Run
1. Create the database:
   ```sql
   CREATE DATABASE BankingSystem2;
