# Banking-System
Modern Banking Analytics Using Business Intelligence (BI)

Project Overview

This project simulates a modern banking system to demonstrate how Business Intelligence (BI) can be used to analyze operational, 
financial, and customer data. The system consists of 30 tables representing accounts, loans, customers, transactions, branches, 
and other relevant banking entities. All tables are populated with realistic synthetic data generated using Python's Faker library.

The database is structured using a Star Schema to enable efficient analytics and KPI computation.

#Objectives

Create a realistic banking data warehouse with multiple related tables.
Implement a Star Schema to optimize queries and analytics.
Populate tables with synthetic data using Python Faker.
Calculate key performance indicators (KPIs) to simulate real-world banking analytics.


Star Schema Structure

Fact Tables: Transactions, Loans, Account Balances
Dimension Tables: Customers, Branches, Accounts, Loan Types, etc.
Relationships: Primary and foreign keys are defined to link dimensions with fact tables, supporting efficient joins for KPI calculations.

![Banking System Diagram](Banking-System/images_schema/Banking_system_diagram.jpg)

KPIs Computed

1# Top 3 Customers with the Highest Total Balance Across All Accounts
#2 Customers Who Have More Than One Active Loan
#3 Transactions That Were Flagged as Fraudulent
#4 Total Loan Amount Issued Per Branch
#5 Customers who made multiple large transactions (above $10,000) within a short time frame (<1 hour)
#6 Customers who have made transactions from different countries within 10 minutes (potential fraud detection)
#7 These KPIs were calculated using SQL queries with CTEs, subqueries, and joins for complex analytics.


Tools and Technologies

#Python for data generation (Faker library)
#SQL Server for database and SQL queries
#SQL for analytics and KPI calculations
