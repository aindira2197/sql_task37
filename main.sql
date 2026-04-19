CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE order_items (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

BEGIN TRANSACTION;
LOCK TABLE customers IN EXCLUSIVE MODE;
LOCK TABLE orders IN EXCLUSIVE MODE;
LOCK TABLE products IN EXCLUSIVE MODE;
LOCK TABLE order_items IN EXCLUSIVE MODE;

INSERT INTO customers (id, name, email) VALUES (1, 'John Doe', 'john@example.com');
INSERT INTO customers (id, name, email) VALUES (2, 'Jane Doe', 'jane@example.com');

INSERT INTO orders (id, customer_id, order_date, total) VALUES (1, 1, '2022-01-01', 100.00);
INSERT INTO orders (id, customer_id, order_date, total) VALUES (2, 2, '2022-01-15', 200.00);

INSERT INTO products (id, name, price) VALUES (1, 'Product A', 50.00);
INSERT INTO products (id, name, price) VALUES (2, 'Product B', 100.00);

INSERT INTO order_items (id, order_id, product_id, quantity) VALUES (1, 1, 1, 2);
INSERT INTO order_items (id, order_id, product_id, quantity) VALUES (2, 2, 2, 1);

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;

COMMIT;

BEGIN TRANSACTION;
LOCK TABLE customers IN EXCLUSIVE MODE;
LOCK TABLE orders IN EXCLUSIVE MODE;
LOCK TABLE products IN EXCLUSIVE MODE;
LOCK TABLE order_items IN EXCLUSIVE MODE;

UPDATE customers SET email = 'john2@example.com' WHERE id = 1;
UPDATE orders SET total = 150.00 WHERE id = 1;
UPDATE products SET price = 60.00 WHERE id = 1;
UPDATE order_items SET quantity = 3 WHERE id = 1;

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;

COMMIT;

BEGIN TRANSACTION;
LOCK TABLE customers IN EXCLUSIVE MODE;
LOCK TABLE orders IN EXCLUSIVE MODE;
LOCK TABLE products IN EXCLUSIVE MODE;
LOCK TABLE order_items IN EXCLUSIVE MODE;

DELETE FROM order_items WHERE id = 1;
DELETE FROM orders WHERE id = 1;
DELETE FROM products WHERE id = 1;
DELETE FROM customers WHERE id = 1;

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;

COMMIT;