USE fleximart_dw;

-- =========================
-- dim_date
-- =========================
INSERT INTO dim_date VALUES
(20240101,'2024-01-01','Monday',1,1,'January','Q1',2024,false),
(20240105,'2024-01-05','Friday',5,1,'January','Q1',2024,false),
(20240110,'2024-01-10','Wednesday',10,1,'January','Q1',2024,false),
(20240115,'2024-01-15','Monday',15,1,'January','Q1',2024,false),
(20240120,'2024-01-20','Saturday',20,1,'January','Q1',2024,true),
(20240125,'2024-01-25','Thursday',25,1,'January','Q1',2024,false),

(20240201,'2024-02-01','Thursday',1,2,'February','Q1',2024,false),
(20240205,'2024-02-05','Monday',5,2,'February','Q1',2024,false),
(20240210,'2024-02-10','Saturday',10,2,'February','Q1',2024,true),
(20240215,'2024-02-15','Thursday',15,2,'February','Q1',2024,false),
(20240220,'2024-02-20','Tuesday',20,2,'February','Q1',2024,false),
(20240225,'2024-02-25','Sunday',25,2,'February','Q1',2024,true);

-- =========================
-- dim_product
-- =========================
INSERT INTO dim_product
(product_id, product_name, category, subcategory, unit_price)
VALUES
('P001','Laptop Pro','Electronics','Laptop',75000),
('P002','Smartphone X','Electronics','Mobile',45000),
('P003','Bluetooth Speaker','Electronics','Audio',3500),
('P004','LED TV 42"','Electronics','Television',38000),
('P005','Wireless Mouse','Electronics','Accessories',1200),

('P006','Men T-Shirt','Fashion','Clothing',1200),
('P007','Women Jeans','Fashion','Clothing',2500),
('P008','Running Shoes','Fashion','Footwear',4200),
('P009','Leather Belt','Fashion','Accessories',1500),
('P010','Jacket','Fashion','Outerwear',5200),

('P011','Rice 5kg','Groceries','Food Grains',650),
('P012','Cooking Oil 1L','Groceries','Edible Oil',180),
('P013','Sugar 1kg','Groceries','Essentials',55),
('P014','Tea Powder','Groceries','Beverages',420),
('P015','Coffee Powder','Groceries','Beverages',650);

-- =========================
-- dim_customer
-- =========================
INSERT INTO dim_customer
(customer_id, customer_name, city, state, customer_segment)
VALUES
('C001','Rahul Sharma','Delhi','Delhi','High Value'),
('C002','Priya Patel','Ahmedabad','Gujarat','Medium Value'),
('C003','Sneha Reddy','Hyderabad','Telangana','High Value'),
('C004','Vikram Singh','Jaipur','Rajasthan','Medium Value'),
('C005','Anjali Mehta','Mumbai','Maharashtra','High Value'),
('C006','Pooja Iyer','Chennai','Tamil Nadu','Medium Value'),
('C007','Karthik Nair','Kochi','Kerala','Medium Value'),
('C008','Deepa Gupta','Bhopal','Madhya Pradesh','Low Value'),
('C009','Arjun Rao','Bangalore','Karnataka','High Value'),
('C010','Suresh Patel','Surat','Gujarat','Medium Value'),
('C011','Neha Shah','Vadodara','Gujarat','High Value'),
('C012','Manish Joshi','Udaipur','Rajasthan','Medium Value');

-- =========================
-- fact_sales (SAFE VERSION)
-- =========================
INSERT INTO fact_sales
(date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount)
VALUES
(20240101,1,1,2,75000,5000,145000),
(20240102,2,2,1,45000,2000,43000),
(20240103,3,3,3,3500,0,10500),
(20240104,4,4,1,38000,3000,35000),
(20240105,5,5,4,1200,0,4800),

(20240106,6,6,2,1200,0,2400),
(20240107,7,7,1,2500,0,2500),
(20240108,8,8,2,4200,400,8000),
(20240109,9,9,3,1500,0,4500),
(20240110,10,10,1,5200,200,5000),

(20240111,11,11,5,650,0,3250),
(20240112,12,12,3,180,0,540),

(20240101,13,1,6,55,0,330),
(20240102,14,2,2,420,0,840),
(20240103,15,3,1,650,0,650),

(20240104,1,4,1,75000,7000,68000),
(20240105,2,5,2,45000,3000,87000),
(20240106,3,6,4,3500,0,14000),
(20240107,4,7,1,38000,2000,36000),
(20240108,5,8,5,1200,0,6000),

(20240109,6,9,3,1200,0,3600),
(20240110,7,10,2,2500,0,5000),
(20240111,8,11,1,4200,0,4200),
(20240112,9,12,4,1500,0,6000);
