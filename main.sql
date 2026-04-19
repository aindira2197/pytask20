CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    price DECIMAL(10, 2),
    description VARCHAR(255)
);

CREATE TABLE order_items (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, name, email, phone, address) VALUES
(1, 'John Doe', 'john@example.com', '123-456-7890', '123 Main St'),
(2, 'Jane Doe', 'jane@example.com', '987-654-3210', '456 Elm St');

INSERT INTO orders (id, customer_id, order_date, total) VALUES
(1, 1, '2022-01-01', 100.00),
(2, 1, '2022-01-15', 200.00),
(3, 2, '2022-02-01', 50.00);

INSERT INTO products (id, name, price, description) VALUES
(1, 'Product 1', 10.00, 'This is product 1'),
(2, 'Product 2', 20.00, 'This is product 2'),
(3, 'Product 3', 30.00, 'This is product 3');

INSERT INTO order_items (id, order_id, product_id, quantity) VALUES
(1, 1, 1, 2),
(2, 1, 2, 1),
(3, 2, 3, 3),
(4, 3, 1, 1);

CREATE VIEW customer_orders AS
SELECT c.id, c.name, o.id AS order_id, o.order_date, o.total
FROM customers c
JOIN orders o ON c.id = o.customer_id;

CREATE VIEW order_details AS
SELECT o.id, p.name, oi.quantity, p.price, o.total
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

SELECT * FROM customer_orders;
SELECT * FROM order_details; 

CREATE PROCEDURE get_customer_orders(@customer_id INT)
AS
BEGIN
    SELECT * FROM customer_orders
    WHERE id = @customer_id;
END;

CREATE PROCEDURE get_order_details(@order_id INT)
AS
BEGIN
    SELECT * FROM order_details
    WHERE order_id = @order_id;
END;

EXEC get_customer_orders 1;
EXEC get_order_details 1;