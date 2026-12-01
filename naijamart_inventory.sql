--  NaijaMart Inventory Management Database


-- Step 1: Create the database
CREATE DATABASE naijamart_db;

-- Step 2: Select the database
USE naijamart_db;

-- Step 3: Verify the selected database
SELECT DATABASE();

-- Step 4: Create the products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
