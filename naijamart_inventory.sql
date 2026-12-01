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

-- Step 5: Insert Products into the Inventory

INSERT INTO products (name, description, category, price, quantity)
VALUES
('Cheerios Cereal 18oz', 'Original toasted oat cereal, 18 oz box', 'Grocery', 5.49, 24),
('Skippy Peanut Butter 16oz', 'Creamy peanut butter, 16 oz jar', 'Grocery', 4.79, 18),
('Heinz Tomato Ketchup 20oz', 'Tomato ketchup, 20 oz bottle', 'Grocery', 3.99, 30),
('Kraft Mac and Cheese 7.25oz', 'Original macaroni and cheese dinner, 7.25 oz box', 'Grocery', 1.29, 65),
('Lays Classic Potato Chips 8oz', 'Classic salted potato chips, 8 oz bag', 'Snacks', 4.99, 12),
('Oreo Cookies Family Pack', 'Chocolate sandwich cookies family size pack', 'Snacks', 5.99, 8),
('Coca-Cola 12-Pack', 'Classic Coca-Cola soft drinks, 12 cans', 'Beverages', 7.49, 40),
('Tropicana Orange Juice 52oz', 'Pure orange juice, 52 oz bottle', 'Beverages', 5.79, 15),
('Great Value Whole Milk 1 Gallon', 'Whole milk, 1 gallon container', 'Dairy', 4.29, 22),
('Philadelphia Cream Cheese 8oz', 'Original cream cheese, 8 oz package', 'Dairy', 4.49, 11),
('DiGiorno Pepperoni Pizza', 'Frozen pepperoni rising crust pizza', 'Frozen Foods', 8.99, 7),
('Tyson Chicken Nuggets 32oz', 'Frozen chicken nuggets, 32 oz bag', 'Frozen Foods', 12.99, 9),
('Tide Laundry Detergent 92oz', 'Liquid laundry detergent, 92 oz bottle', 'Household', 16.99, 5),
('Dawn Dish Soap 18oz', 'Dishwashing liquid, 18 oz bottle', 'Household', 4.99, 35),
('Colgate Total Toothpaste 4.8oz', 'Fluoride toothpaste, 4.8 oz tube', 'Personal Care', 3.99, 28);

-- Verify inserted products
SELECT * FROM products;

-- Count inventory records
SELECT COUNT(*) AS total_products
FROM products;

-- 5. RETRIEVING PRODUCTS WITH SELECT
-- 5.1 Retrieve all products
SELECT * FROM products;

-- 5.2 Retrieve selected columns
SELECT name, price, quantity
FROM products;

-- 5.3 Retrieve products by category
SELECT *
FROM products
WHERE category = 'Beverages';

-- 5.4 Retrieve products priced above $5
SELECT *
FROM products
WHERE price > 5.00;

-- 5.5 Retrieve products with low stock
SELECT *
FROM products
WHERE quantity < 10;

-- STEP 6: SORTING AND LIMITING RESULTS

USE naijamart_db;

-- 6.1 Sort products by price (ascending)
SELECT *
FROM products
ORDER BY price ASC;

-- 6.2 Sort products by price (descending)
SELECT *
FROM products
ORDER BY price DESC;

-- 6.3 Sort products alphabetically
SELECT *
FROM products
ORDER BY name ASC;

-- 6.4 Display the five most expensive products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;

-- 6.5 Display the five products with the lowest stock
SELECT *
FROM products
ORDER BY quantity ASC
LIMIT 5;

-- STEP 7: UPDATING PRODUCT INFORMATION

USE naijamart_db;

-- 7.1 Update a product's price
UPDATE products
SET price = 5.99
WHERE name = 'Cheerios Cereal 18oz';

-- 7.2 Verify the price update
SELECT name, price, quantity
FROM products
WHERE name = 'Cheerios Cereal 18oz';

-- 7.3 Update a product's stock quantity
UPDATE products
SET quantity = 40
WHERE name = 'Cheerios Cereal 18oz';

-- 7.4 Update multiple fields
UPDATE products
SET
    price = 5.29,
    quantity = 25
WHERE name = 'Skippy Peanut Butter 16oz';

-- 7.5 Verify both product updates
SELECT name, price, quantity
FROM products
WHERE name IN (
    'Cheerios Cereal 18oz',
    'Skippy Peanut Butter 16oz'
);

-- STEP 8: DELETING PRODUCTS

USE naijamart_db;

-- 8.1 Identify the product before deletion
SELECT *
FROM products
WHERE name = 'Oreo Cookies Family Pack';

-- 8.2 Delete the selected product
DELETE FROM products
WHERE name = 'Oreo Cookies Family Pack';

-- 8.3 Verify the deletion
SELECT *
FROM products
WHERE name = 'Oreo Cookies Family Pack';

-- 8.4 Count remaining products
SELECT COUNT(*) AS total_products
FROM products;