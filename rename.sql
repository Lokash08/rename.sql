-- 1. Create table products (id, name, price)
CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2)
);

-- 2. Add a new column stock INT using ALTER TABLE
ALTER TABLE products
ADD COLUMN stock INT;

-- 3. Rename column price to unit_price
ALTER TABLE products
RENAME COLUMN price TO unit_price;

-- 4. Insert 5 products into the table
INSERT INTO products (id, name, unit_price, stock) VALUES
(1, 'Laptop', 55000.00, 10),
(2, 'Keyboard', 750.00, 30),
(3, 'Mouse', 450.00, 25),
(4, 'Monitor', 9500.00, 15),
(5, 'USB Cable', 150.00, 50);

-- 5. Update the stock of one product
UPDATE products
SET stock = 60
WHERE id = 5;

-- 6. Delete one product from the table
DELETE FROM products
WHERE id = 3;

