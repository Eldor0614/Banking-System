import os

from faker import Faker
import pyodbc
from datetime import datetime
import random

# -------------------------------
# CONFIG
# -------------------------------
SERVER = os.environ.get("SQL_SERVER", "localhost")
DATABASE = os.environ.get("SQL_DATABASE", "BankingSystemPRJ")

CUSTOMER_COUNT = 3000
CUSTOMERS_WITH_CARDS = 2000   # only these customers get credit cards
CARD_MIN = 0
CARD_MAX = 3
MIN_TRANS = 5
MAX_TRANS = 20

fake = Faker()

# -------------------------------
# SQL CONNECTION
# -------------------------------
conn = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    "Trusted_Connection=yes;"
)
cursor = conn.cursor()

# -------------------------------
# INSERT CUSTOMERS
# -------------------------------
print("Inserting customers...")

insert_customer = """
INSERT INTO dbo.Customers
(FullName, DOB, Email, PhoneNumber, Address, NationalID, TaxID,
EmploymentStatus, AnnualIncome, CreatedAt, UpdatedAt)
OUTPUT INSERTED.CustomerID
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
"""

employment_status_list = ["Employed", "Unemployed", "Student", "Self-Employed", "Retired"]

customer_ids = []

for _ in range(CUSTOMER_COUNT):
    full_name = fake.name()
    dob = fake.date_of_birth(minimum_age=18, maximum_age=80)
    email = fake.email()
    phone = fake.phone_number()
    address = fake.address().replace("\n", ", ")[:200]
    national_id = fake.ssn()
    tax_id = fake.random_number(digits=9)
    employment = random.choice(employment_status_list)
    annual_income = round(random.uniform(2000, 200000), 2)
    created_at = datetime.now()
    updated_at = datetime.now()

    cursor.execute(insert_customer, (
        full_name, dob, email, phone, address, national_id, tax_id,
        employment, annual_income, created_at, updated_at
    ))

    new_id = cursor.fetchone()[0]
    customer_ids.append(new_id)

conn.commit()
print(f"{len(customer_ids)} customers inserted successfully!")


# -------------------------------
# ASSIGN CREDIT CARDS
# -------------------------------
print("Inserting credit cards...")

insert_card = """
INSERT INTO dbo.CreditCards
(CustomerID, CardNumber, CardType, CVV, ExpiryDate, Limit, Status)
OUTPUT INSERTED.CardID
VALUES (?, ?, ?, ?, ?, ?, ?)
"""

card_types = ["Visa", "MasterCard", "AmEx"]
card_status = ["Active", "Inactive", "Blocked"]

# Random 2000 customer kredit kartaga ega bo'ladi
customers_with_cards = random.sample(customer_ids, CUSTOMERS_WITH_CARDS)

card_ids = []

for cust in customers_with_cards:
    num_cards = random.randint(CARD_MIN, CARD_MAX)

    for _ in range(num_cards):
        card_number = fake.credit_card_number()
        card_type = random.choice(card_types)
        cvv = random.randint(100, 999)
        expiry = fake.date_between(start_date="today", end_date="+4y")
        limit = round(random.uniform(500, 10000), 2)
        status = random.choice(card_status)

        cursor.execute(insert_card, (
            cust, card_number, card_type, cvv, expiry, limit, status
        ))

        card_id = cursor.fetchone()[0]
        if card_id:  # NULL bo'lmasligiga ishonch
            card_ids.append(card_id)

conn.commit()
print(f"{len(card_ids)} credit cards inserted successfully!")


# -------------------------------
# INSERT CREDIT CARD TRANSACTIONS
# -------------------------------
print("Inserting credit card transactions...")

insert_trans = """
INSERT INTO dbo.CreditCardTransactions
(CardID, Merchant, Amount, Currency,  TransactionDate, Status)
VALUES (?, ?, ?, ?, ?, ?)
"""

trx_status = ["Completed", "Pending", "Failed"]

transaction_count = 0

for card_id in card_ids:

    if not card_id:
        continue

    t_count = random.randint(MIN_TRANS, MAX_TRANS)

    for _ in range(t_count):
        amount = round(random.uniform(5, 500), 2)
        currency = random.choice(["USD", "EUR", "GBP", "UZS"])
        merchant = fake.company()
        trx_date = fake.date_between(start_date="-2y", end_date="today")
        status = random.choice(trx_status)

        cursor.execute(insert_trans, (
            card_id, merchant, amount, currency, trx_date, status
        ))
