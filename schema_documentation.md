# FlexiMart Database Schema Documentation

## Overview
This document describes the relational database schema used in the FlexiMart data architecture project.  
The schema is designed to support customer management, product catalog, and sales transactions.

---

## Tables Description

### 1. customers
Stores customer information.

| Column Name        | Data Type        | Description |
|--------------------|------------------|-------------|
| customer_id        | INT (PK)         | Unique customer identifier |
| first_name         | VARCHAR(50)      | Customer first name |
| last_name          | VARCHAR(50)      | Customer last name |
| email              | VARCHAR(100)     | Unique email address |
| phone              | VARCHAR(20)      | Customer phone number |
| city               | VARCHAR(50)      | City of customer |
| registration_date  | DATE             | Registration date |

---

### 2. products
Stores product catalog information.

| Column Name      | Data Type        | Description |
|------------------|------------------|-------------|
| product_id       | INT (PK)         | Unique product identifier |
| product_name     | VARCHAR(100)     | Name of the product |
| category         | VARCHAR(50)      | Product category |
| price            | DECIMAL(10,2)    | Unit price |
| stock_quantity   | INT              | Available stock |

---

### 3. orders
Stores order-level transaction data.

| Column Name     | Data Type        | Description |
|-----------------|------------------|-------------|
| order_id        | INT (PK)         | Unique order identifier |
| customer_id     | INT (FK)         | References customers(customer_id) |
| order_date      | DATE             | Order date |
| total_amount    | DECIMAL(10,2)    | Total order value |
| status          | VARCHAR(20)      | Order status |

---

### 4. order_items
Stores item-level order details.

| Column Name   | Data Type        | Description |
|---------------|------------------|-------------|
| order_item_id | INT (PK)         | Unique order item ID |
| order_id      | INT (FK)         | References orders(order_id) |
| product_id    | INT (FK)         | References products(product_id) |
| quantity      | INT              | Quantity ordered |
| unit_price    | DECIMAL(10,2)    | Price per unit |
| subtotal      | DECIMAL(10,2)    | quantity × unit_price |

---

## Relationships
- One customer can place multiple orders
- One order can have multiple order items
- One product can appear in multiple order items

---

## Schema Type
Relational Database (MySQL)

---
