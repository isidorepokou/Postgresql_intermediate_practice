-- Create table (if not already created)
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2)
);

-- Insert 50 randomized entries
INSERT INTO orders (order_id, customer_id, order_date, amount) VALUES
(1, 101, '2025-01-05', 245.30),
(2, 108, '2025-01-12', 120.75),
(3, 115, '2025-01-18', 560.40),
(4, 103, '2025-01-22', 75.20),
(5, 119, '2025-01-29', 310.00),
(6, 104, '2025-02-03', 480.50),
(7, 111, '2025-02-07', 95.00),
(8, 106, '2025-02-12', 670.25),
(9, 117, '2025-02-15', 210.40),
(10, 109, '2025-02-20', 330.00),
(11, 102, '2025-03-01', 150.00),
(12, 118, '2025-03-05', 420.75),
(13, 105, '2025-03-10', 95.60),
(14, 120, '2025-03-15', 780.00),
(15, 107, '2025-03-20', 260.40),
(16, 113, '2025-03-25', 340.00),
(17, 116, '2025-03-30', 125.50),
(18, 110, '2025-04-04', 510.75),
(19, 114, '2025-04-09', 85.20),
(20, 101, '2025-04-14', 295.00),
(21, 108, '2025-04-19', 460.40),
(22, 115, '2025-04-24', 105.00),
(23, 103, '2025-04-29', 690.25),
(24, 119, '2025-05-03', 215.40),
(25, 104, '2025-05-08', 335.00),
(26, 111, '2025-05-13', 145.00),
(27, 106, '2025-05-18', 425.75),
(28, 117, '2025-05-23', 98.60),
(29, 109, '2025-05-28', 785.00),
(30, 102, '2025-06-02', 265.40),
(31, 118, '2025-06-07', 345.00),
(32, 105, '2025-06-12', 130.50),
(33, 120, '2025-06-17', 515.75),
(34, 107, '2025-06-22', 90.20),
(35, 113, '2025-06-27', 305.00),
(36, 116, '2025-07-02', 470.40),
(37, 110, '2025-07-07', 110.00),
(38, 114, '2025-07-12', 695.25),
(39, 101, '2025-07-17', 225.40),
(40, 108, '2025-07-22', 355.00),
(41, 115, '2025-07-27', 155.00),
(42, 103, '2025-08-01', 430.75),
(43, 119, '2025-08-06', 100.60),
(44, 104, '2025-08-11', 790.00),
(45, 111, '2025-08-16', 270.40),
(46, 106, '2025-08-21', 350.00),
(47, 117, '2025-08-26', 135.50),
(48, 109, '2025-08-31', 520.75),
(49, 102, '2025-09-05', 92.20),
(50, 118, '2025-09-10', 315.00);

SELECT * FROM orders;

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Seed with random data
INSERT INTO employees (name, department, salary) VALUES
('Alice Johnson', 'HR', 3500.00),
('Bob Smith', 'IT', 4200.50),
('Charlie Brown', 'Finance', 5100.75),
('Diana Prince', 'Marketing', 3900.20),
('Ethan Hunt', 'Sales', 4500.00),
('Fiona Davis', 'IT', 4700.80),
('George Miller', 'Finance', 5200.00),
('Hannah Lee', 'HR', 3600.40),
('Ian Clark', 'Sales', 4100.00),
('Julia Roberts', 'Marketing', 3800.60),
('Kevin Adams', 'IT', 4950.00),
('Laura White', 'Finance', 5300.25),
('Michael Scott', 'HR', 3400.00),
('Nina Torres', 'Sales', 4600.75),
('Oscar King', 'Marketing', 4000.00),
('Paula Green', 'IT', 4800.90),
('Quentin Blake', 'Finance', 5500.00),
('Rachel Kim', 'HR', 3700.50),
('Sam Wilson', 'Sales', 4300.00),
('Tina Brown', 'Marketing', 3950.20);

SELECT * FROM employees;

-- Create products table
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- Seed with random data
INSERT INTO products (product_name, price) VALUES
('Wireless Mouse', 25.99),
('Mechanical Keyboard', 89.50),
('USB-C Charger', 19.75),
('Gaming Headset', 120.00),
('External Hard Drive', 75.40),
('Smartphone Case', 15.20),
('Bluetooth Speaker', 55.00),
('LED Monitor 24"', 180.90),
('Portable SSD', 99.99),
('Webcam HD', 45.60),
('Laptop Stand', 32.00),
('Noise Cancelling Earbuds', 150.25),
('Smartwatch', 210.00),
('HDMI Cable', 12.50),
('Graphics Tablet', 135.75),
('Power Bank', 40.00),
('Wireless Router', 85.20),
('Microphone USB', 65.00),
('VR Headset', 299.99),
('Portable Projector', 220.50);


--Q1 SOLUTION
SELECT order_id
FROM orders 
WHERE order_date > '2025-01-01' AND amount> 500;

--Q2 SOLUTION
--employees from the IT department whose salary is between 3000 and 6000.
SELECT name
FROM employees
WHERE department = 'IT' AND salary BETWEEN 3000 AND 6000;

/* Q3. SOLUTION 
Table: students with columns: student_id, name, age, grade.
select students whose grade is not equal to 'C' and age is less than 22. */
SELECT name
FROM students
WHERE grade <> 'C' AND age < 22;

/* Q4. SOLUTION 
Table: products with columns: product_id, product_name, price.
find products whose name starts with 'S' and price is less than 100. */
SELECT product_name
FROM products
WHERE product_name LIKE 'S%' AND price < 100;

/* Q5. SOLUTION 
Table: customers with columns: cust_id, cust_name, city.
select customers who live in Bouaké or Abidjan, but exclude those whose names are NULL. */

SELECT cust_name
FROM customers
WHERE city='Bouaké' OR 'Abidjan' AND cust_name IS NULL;



/* Q6.  SOLUTION
Table: orders with columns: order_id, customer_id, status, amount.
select orders where the status is either 'Pending' or 'Shipped', and the amount is less than 1000.*/
SELECT order_id
FROM odrers
WHERE (status = 'Pending' OR status = 'Shipped') AND amount <1000;

-- Q7. SOLUTION 
-- Table: employees with columns: emp_id, name, department, hire_date.
-- find employees hired between January 1, 2020 and December 31, 2022, but only from the HR department.
SELECT name
FROM employees
WHERE  department = 'HR' AND (hire_date BETWEEN 2022-01-01 AND 2023-12-31);

-- Q8. SOLUTION 
-- Table: students with columns: student_id, name, age, grade.
-- select students whose grade is either 'A' or 'B', but exclude those younger than 20.
SELECT name
FROM students
WHERE age < 20 AND (grade ='A' OR grade ='B' );
-- Q9. SOLUTION 
-- Table: products with columns: product_id, product_name, category, price.
-- find products in the 'Electronics' category where the price is not between 200 and 800.
SELECT product_name
FROM products
WHERE category = 'Electronics' AND (price <200 OR price > 800);

-- Q10. SOLUTION  
-- Table: customers with columns: cust_id, cust_name, city, email.
-- select customers who live in Yamoussoukro, but only include those whose email is not NULL and ends with '.ci'

SELECT cust_name
FROM customers
WHERE city = 'Yamoussoukro' AND email IS NOT NULL AND email LIKE '%.ci';

SELECT name
FROM employees
WHERE department = 'Finance' AND name IS NOT NULL AND name LIKE '%e'