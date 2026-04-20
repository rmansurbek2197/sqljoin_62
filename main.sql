CREATE MATERIALIZED VIEW komplex_view AS 
SELECT 
    o.order_id, 
    c.customer_name, 
    p.product_name, 
    o.order_date, 
    o.total_price,
    e.employee_name 
FROM 
    orders o 
JOIN 
    customers c ON o.customer_id = c.customer_id 
JOIN 
    products p ON o.product_id = p.product_id 
JOIN 
    employees e ON o.employee_id = e.employee_id;

CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    product_id INT,
    employee_id INT,
    order_date DATE,
    total_price DECIMAL(10, 2)
);

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(100)
);

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(100)
);

INSERT INTO customers (customer_id, customer_name) 
VALUES 
(1, 'John Doe'),
(2, 'Jane Doe'),
(3, 'Bob Smith');

INSERT INTO products (product_id, product_name) 
VALUES 
(1, 'Product A'),
(2, 'Product B'),
(3, 'Product C');

INSERT INTO employees (employee_id, employee_name) 
VALUES 
(1, 'Employee 1'),
(2, 'Employee 2'),
(3, 'Employee 3');

INSERT INTO orders (order_id, customer_id, product_id, employee_id, order_date, total_price) 
VALUES 
(1, 1, 1, 1, '2022-01-01', 100.00),
(2, 2, 2, 2, '2022-01-15', 200.00),
(3, 3, 3, 3, '2022-02-01', 300.00);

SELECT * FROM komplex_view; 

CREATE INDEX idx_orders_order_id ON orders (order_id);
CREATE INDEX idx_customers_customer_id ON customers (customer_id);
CREATE INDEX idx_products_product_id ON products (product_id);
CREATE INDEX idx_employees_employee_id ON employees (employee_id);

REFRESH MATERIALIZED VIEW komplex_view;

DROP TABLE orders;
DROP TABLE customers;
DROP TABLE products;
DROP TABLE employees;
DROP MATERIALIZED VIEW komplex_view; 

CREATE MATERIALIZED VIEW test_view AS 
SELECT * FROM kompleks_view; 

CREATE TABLE test_table (
    test_id INT,
    test_name VARCHAR(100)
);

INSERT INTO test_table (test_id, test_name) 
VALUES 
(1, 'Test 1'),
(2, 'Test 2');

SELECT * FROM test_view;
SELECT * FROM test_table; 

DROP TABLE test_table;
DROP MATERIALIZED VIEW test_view;