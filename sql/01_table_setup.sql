CREATE DATABASE IF NOT EXISTS superstore_db;
USE superstore_db;

-- DOUBLE keeps the source amounts' fractional values; reports round to dollars.
CREATE TABLE IF NOT EXISTS orders (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    ship_date DATE NOT NULL,
    ship_mode VARCHAR(30) NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    segment VARCHAR(30) NOT NULL,
    country VARCHAR(50) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(50) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    region VARCHAR(20) NOT NULL,
    product_id VARCHAR(25) NOT NULL,
    category VARCHAR(40) NOT NULL,
    sub_category VARCHAR(50) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    sales DOUBLE NOT NULL,
    quantity INT NOT NULL,
    discount DOUBLE NOT NULL,
    profit DOUBLE NOT NULL
);