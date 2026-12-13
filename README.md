# 🏦 Banking System Analytics

![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-CC2927?logo=microsoftsqlserver&logoColor=white)
![Python](https://img.shields.io/badge/Python-Faker%20%2B%20pyodbc-3776AB?logo=python&logoColor=white)
![Focus](https://img.shields.io/badge/focus-fraud%20%26%20risk%20analytics-2AABEE)

A simulated banking data warehouse on **SQL Server** with 30 related tables, filled with realistic synthetic data
generated in **Python** (Faker), and SQL analytics for customer value, lending and **fraud detection**.

![Database diagram](images/banking_system_diagram.jpg)

## Overview

The goal is to show how Business Intelligence works on banking data: operations, finance, customers and risk.
The schema separates facts (transactions, loans, balances) from dimensions (customers, branches, accounts, loan
types), so KPI queries stay simple and fast.

| Area | Tables |
|---|---|
| Customers and compliance | `Customers`, `KYC`, `CreditScores`, `AMLCases`, `RegulatoryReports` |
| Accounts and payments | `Accounts`, `Transactions`, `BillPayments`, `MobileBankingTransactions`, `ForeignExchange` |
| Cards and merchants | `CreditCards`, `CreditCardTransactions`, `Merchants`, `MerchantTransactions` |
| Lending | `Loans`, `LoanPayments`, `DebtCollection` |
| Investments and insurance | `Investments`, `StockTradingAccounts`, `InsurancePolicies`, `Claims` |
| Digital channels and security | `OnlineBankingUsers`, `UserAccessLogs`, `FraudDetection`, `CyberSecurity` |
| Organisation | `Branches`, `Employees`, `Departments`, `Salaries`, `EmployeeAttendance` |

## Synthetic data

[`python_faker/faker_sample.py`](python_faker/faker_sample.py) connects to SQL Server with `pyodbc` and inserts:

- 3 000 customers with names, dates of birth, contacts, IDs, employment and income;
- credit cards for 2 000 of them (0 to 3 cards each; Visa, MasterCard or AmEx; limits, expiry dates, statuses);
- 5 to 20 card transactions per card over the last two years, in USD, EUR, GBP or UZS.

## KPIs

All queries are in [`SQL/02_kpis.sql`](SQL/02_kpis.sql).

| # | Question | Technique |
|---|---|---|
| 1 | Top 3 customers by total balance across all accounts | CTE, `DENSE_RANK` |
| 2 | Customers with more than one active loan | CTE, aggregation |
| 3 | Fraud cases with high or critical risk, with the customer | CTE, joins |
| 4 | Total loan amount issued per branch | CTE, joins, aggregation |
| 5 | Rapid repeated payments: completed transactions on the same account less than an hour apart | `LAG`, `DATEDIFF` |
| 6 | Transactions by the same customer less than 10 minutes apart, with branch and country | `LAG`, `DATEDIFF`, chained CTEs |

Queries 5 and 6 look for typical fraud red flags: bursts of payments on one account, and activity in quick
succession across branches.

## Repository structure

```
SQL/
  01_create_tables.sql         the 30 tables, keys and relationships
  02_kpis.sql                  KPI and fraud queries
python_faker/faker_sample.py   synthetic data generator
images/banking_system_diagram.jpg   database diagram
```

## How to run

1. Create a database in SQL Server (for example `BankingSystemPRJ`) and run `SQL/01_create_tables.sql` in it.
2. Install the Python packages: `pip install faker pyodbc` (and the "ODBC Driver 17 for SQL Server").
3. Set your server and database, then run the generator:
   ```bash
   set SQL_SERVER=localhost
   set SQL_DATABASE=BankingSystemPRJ
   python python_faker/faker_sample.py
   ```
4. Run the queries in `SQL/02_kpis.sql` one by one.

## Tools

SQL Server (T-SQL), Python (Faker, pyodbc), SQL Server Management Studio.

## Author

Eldor Ravshanov · [GitHub](https://github.com/Eldor0614)
