CREATE DATABASE retail_project;
USE retail_project;

-- 2. Tables உருவாக்குதல் (Customers, Products, Orders)
CREATE TABLE customers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(50)
);

CREATE TABLE products (
    Product_ID VARCHAR(10) PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(30)
);

CREATE TABLE orders (
    Order_ID VARCHAR(15) PRIMARY KEY,
    Customer_ID VARCHAR(10),
    Product_ID VARCHAR(10),
    Region VARCHAR(20),
    Sales DECIMAL(10,2),
    Discount DECIMAL(4,2),
    Profit DECIMAL(10,2),
    FOREIGN KEY (Customer_ID) REFERENCES customers(Customer_ID),
    FOREIGN KEY (Product_ID) REFERENCES products(Product_ID)
);

-- 3. மாதிரி தரவுகளை (Sample Data) உள்ளிடுதல்
INSERT INTO customers VALUES 
('C01', 'Arun Kumar'), ('C02', 'Priya S'), ('C03', 'Karthik R');

INSERT INTO products VALUES 
('P01', 'Office Chair', 'Furniture'),
('P02', 'Study Table', 'Furniture'),
('P03', 'Wireless Mouse', 'Technology'),
('P04', 'Laptop Stand', 'Technology');

INSERT INTO orders VALUES 
('ORD101', 'C01', 'P01', 'South', 5000.00, 0.00, 1200.00),
('ORD102', 'C02', 'P02', 'North', 8000.00, 0.30, -500.00),
('ORD103', 'C03', 'P03', 'South', 1500.00, 0.10, 400.00),
('ORD104', 'C01', 'P04', 'East', 2500.00, 0.00, 700.00),
('ORD105', 'C02', 'P01', 'West', 5000.00, 0.25, -200.00);