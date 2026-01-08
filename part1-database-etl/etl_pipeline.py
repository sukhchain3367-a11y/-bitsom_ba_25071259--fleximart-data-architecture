# etl_pipeline.py
# FlexiMart ETL Pipeline
# Author: Sukhchain

import pandas as pd
import mysql.connector
import re

# -------------------------------
# Database Configuration
# -------------------------------
DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "root123",
    "database": "fleximart"
}

# -------------------------------
# Helper Functions
# -------------------------------
def standardize_phone(phone):
    if pd.isna(phone):
        return None
    digits = re.sub(r'\D', '', str(phone))
    if len(digits) == 10:
        return "+91-" + digits
    return None

def standardize_category(cat):
    if pd.isna(cat):
        return "Unknown"
    return str(cat).strip().title()

def parse_date(date_val):
    try:
        return pd.to_datetime(date_val, dayfirst=True).strftime('%Y-%m-%d')
    except:
        return None

# -------------------------------
# Connect to MySQL
# -------------------------------
conn = mysql.connector.connect(**DB_CONFIG)
cursor = conn.cursor()

report = []

# -------------------------------
# EXTRACT
# -------------------------------
customers = pd.read_csv("../data/customers_raw.csv")
products = pd.read_csv("../data/products_raw.csv")
sales = pd.read_csv("../data/sales_raw.csv")

# -------------------------------
# TRANSFORM - CUSTOMERS
# -------------------------------
cust_initial = len(customers)
customers.drop_duplicates(subset=['email'], inplace=True)

customers['phone'] = customers['phone'].apply(standardize_phone)
customers['registration_date'] = customers['registration_date'].apply(parse_date)

# -------------------------------
# LOAD - CUSTOMERS
# -------------------------------
cust_loaded = 0
for _, row in customers.iterrows():
    try:
        cursor.execute("""
            INSERT IGNORE INTO customers
            (first_name, last_name, email, phone, city, registration_date)
            VALUES (%s, %s, %s, %s, %s, %s)
        """, (
            row['first_name'],
            row['last_name'],
            row['email'],
            row['phone'],
            row['city'],
            row['registration_date']
        ))
        cust_loaded += cursor.rowcount
    except:
        pass

conn.commit()
report.append(f"Customers processed: {cust_initial}")
report.append(f"Customers loaded: {cust_loaded}")

# -------------------------------
# TRANSFORM - PRODUCTS
# -------------------------------
prod_initial = len(products)
products.drop_duplicates(inplace=True)

products['price'] = products['price'].fillna(products['price'].mean())
products['stock_quantity'] = products['stock_quantity'].fillna(0)
products['category'] = products['category'].apply(standardize_category)

# -------------------------------
# LOAD - PRODUCTS
# -------------------------------
prod_loaded = 0
for _, row in products.iterrows():
    try:
        cursor.execute("""
            INSERT INTO products
            (product_name, category, price, stock_quantity)
            VALUES (%s, %s, %s, %s)
        """, (
            row['product_name'],
            row['category'],
            row['price'],
            row['stock_quantity']
        ))
        prod_loaded += 1
    except:
        pass

conn.commit()
report.append(f"Products processed: {prod_initial}")
report.append(f"Products loaded: {prod_loaded}")

# -------------------------------
# TRANSFORM - SALES
# -------------------------------
sales['transaction_date'] = sales['transaction_date'].apply(parse_date)
sales.dropna(subset=['customer_id', 'product_id', 'transaction_date'], inplace=True)

sales_initial = len(sales)
sales_loaded = 0

# -------------------------------
# LOAD - ORDERS & ORDER ITEMS
# -------------------------------
for _, row in sales.iterrows():
    try:
        quantity = int(row['quantity'])
        unit_price = float(row['unit_price'])
        total_amount = quantity * unit_price

        customer_id = int(str(row['customer_id']).replace('C', ''))
        product_id = int(str(row['product_id']).replace('P', ''))

        cursor.execute("""
            INSERT INTO orders
            (customer_id, order_date, total_amount, status)
            VALUES (%s, %s, %s, %s)
        """, (
            customer_id,
            row['transaction_date'],
            total_amount,
            'Completed'
        ))

        order_id = cursor.lastrowid

        cursor.execute("""
            INSERT INTO order_items
            (order_id, product_id, quantity, unit_price, subtotal)
            VALUES (%s, %s, %s, %s, %s)
        """, (
            order_id,
            product_id,
            quantity,
            unit_price,
            total_amount
        ))

        sales_loaded += 1

    except:
        pass

conn.commit()
report.append(f"Sales processed: {sales_initial}")
report.append(f"Sales loaded: {sales_loaded}")

# -------------------------------
# DATA QUALITY REPORT
# -------------------------------
with open("data_quality_report.txt", "w") as f:
    for line in report:
        f.write(line + "\n")

cursor.close()
conn.close()

print("ETL Pipeline executed successfully.")
