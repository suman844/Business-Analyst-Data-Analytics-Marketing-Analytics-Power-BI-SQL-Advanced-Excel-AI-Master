Create database employee_sheet;
use employee_sheet;
CREATE TABLE employees (
emp_id INT,
emp_name VARCHAR(50),
dept_id INT,
salary DECIMAL(10,2)
);
INSERT INTO employees (emp_id, emp_name, dept_id, salary)
VALUES
(1, 'Rahul', 10, 50000),
(2, 'Priya', 20, 60000),
(3, 'Amit', 30, 55000),
(4, 'Neha', 20, 70000),
(5, 'Rohit', NULL, 45000);
   CREATE  TABLE departments (
    dept_id INT,
    dept_name VARCHAR(50)
);
 INSERT INTO departments (dept_id, dept_name)
VALUES
    (10, 'HR'),
    (20, 'Finance'),
    (30, 'IT'),
    (40, 'Marketing');
Select *from employees; 
Select *from departments; 
select e.emp_name, d.dept_name from employees e left join departments d on
e.dept_id = d.dept_id;
Select d.dept_name, e.emp_name from departments d left join employees e on
e.dept_id = d.dept_id;
select d.dept_name, e.emp_name from employees e left join departments d on
e.dept_id = d.dept_id;
CREATE  TABLE customers (
    customer_id INT,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);
 INSERT INTO customers (customer_id, customer_name, city, signup_date)
VALUES
    (101, 'Rahul Sharma', 'Delhi', '2025-01-10'),
    (102, 'Priya Mehta', 'Mumbai', '2025-02-15'),
    (103, 'Amit Verma', 'Bangalore', '2025-03-20'),
    (104, 'Neha Singh', 'Pune', '2025-04-05'),
    (105, 'Rohit Jain', 'Jaipur', '2025-05-12'),
    (106, 'Ankit Gupta', 'Delhi', '2025-06-18'),
    (107, 'Sneha Kapoor', 'Mumbai', '2025-07-22'),
    (108, 'Karan Malhotra', 'Chennai', '2025-08-10');
    CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    product_id INT,
    quantity INT,
    order_amount DECIMAL(10,2),
    sales_rep_id INT
);
INSERT INTO orders
    (order_id, customer_id, order_date, product_id, quantity, order_amount, sales_rep_id)
VALUES
    (5001, 101, '2025-08-01', 201, 2, 2400, 301),
    (5002, 101, '2025-08-15', 202, 1, 1500, 302),
    (5003, 102, '2025-08-18', 203, 3, 4500, 301),
    (5004, 103, '2025-08-20', 201, 1, 1200, 303),
    (5005, 103, '2025-08-25', 204, 2, 5000, 303),
    (5006, 104, '2025-08-27', 205, 1, 3500, 302),
    (5007, 105, '2025-09-01', 202, 2, 3000, 304),
    (5008, 101, '2025-09-03', 205, 1, 3500, 301),
    (5009, 106, '2025-09-05', 206, 2, 6000, 305),
    (5010, 107, '2025-09-07', 203, 1, 1500, 304);
    CREATE  TABLE products (
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
 INSERT INTO products
    (product_id, product_name, category, price)
VALUES
    (201, 'Laptop Stand', 'Accessories', 1200),
    (202, 'Wireless Mouse', 'Accessories', 1500),
    (203, 'Keyboard', 'Accessories', 1500),
    (204, 'Monitor', 'Electronics', 2500),
    (205, 'Headphones', 'Audio', 3500),
    (206, 'Webcam', 'Electronics', 3000),
    (207, 'USB Hub', 'Accessories', 900);
 CREATE  table sales_employees (
    employee_id INT,
    employee_name VARCHAR(100),
    department_id INT,
    manager_id INT
);
INSERT INTO sales_employees
    (employee_id, employee_name, department_id, manager_id)
VALUES
    (301, 'Arjun', 10, NULL),
    (302, 'Meera', 10, 301),
    (303, 'Vikram', 20, 301),
    (304, 'Pooja', 20, 301),
    (305, 'Sahil', 30, 303),
    (306, 'Nisha', 30, 303),
    (307, 'Ravi', 40, NULL);
    CREATE  TABLE departments_1 (
    department_id INT,
    department_name VARCHAR(100),
    location VARCHAR(100)
);
 INSERT INTO departments_1
    (department_id, department_name, location)
VALUES
    (10, 'Inside Sales', 'Delhi'),
    (20, 'Enterprise Sales', 'Mumbai'),
    (30, 'Online Sales', 'Bangalore'),
    (40, 'Customer Success', 'Pune'),
    (50, 'Marketing', 'Hyderabad');
Select *from customers;
Select *from orders;
Select *from sales_employees;
Select *from products;
Select*from departments_1;
Select c.customer_name, sum(o.order_amount) as Total_orders from customers c left join orders o on
c.customer_id = o.customer_id group by c.customer_name; 
Select c.customer_id, c.customer_name, count(o.order_id) as count_order from customers c left join orders
o on c.customer_id = o.customer_id group by c.customer_id, c.customer_name 
order by count_order desc; 
Select *from orders;
Select *from products;
select p.product_name, p.category from orders o left join products p on
p.product_id=o.product_id where order_id is Null; 
SELECT p.product_id, p.product_name from products p left join orders o
 on o.product_id = p.product_id where order_id is Null;
Select p.product_id, p.product_name from products p left join orders o on 
 o.product_id = p.product_id where order_id is Null;
 Select *from orders;
 Select *from customers; 
 Select c.Customer_id, c.customer_name, o.order_id from customers c left join orders o 
 on c.customer_id = o.customer_id where order_id is Null; 
 Select *from orders;
Select *from sales_employees;
Select s.employee_id, s.employee_name from sales_employees s left join orders o
on s.employee_id = o.sales_rep_id where order_id is Null;
 Select *from orders;
 Select *from products;
 Select p.product_id, p.product_name from products p left join orders o on
 p.product_id = o.product_id where o.order_id is null; 
 Select *from sales_employees;
 Select *from orders;
 Select s.employee_id, s.employee_name , sum(o.order_amount) as Sum_order from
 sales_employees s left join orders o 
 on o.sales_rep_id = s.employee_id group by s.employee_id, s.employee_name ;
  Select *from orders;
  Select *from customers; 
  Select c.customer_id, c.customer_name, sum(o.order_amount) as Total_amount 
  from customers c left join orders o on o.customer_id = c.customer_id 
  group by c.customer_id, c.customer_name;
  Select *from customers; 
  Select *from orders;
  Select c.city, count(distinct c.customer_id) as count_Customer from customers c left join
  orders o on c.customer_id = o.customer_id group by c.city;
  Select c.city, count(c.customer_id) as count_Customer from customers c left join
  orders o on c.customer_id = o.customer_id group by c.city;
  Select *from products;
  SELECT c.customer_name, c.city,
       COUNT(DISTINCT c.customer_id) AS count_Customer
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city, c.customer_name;
Select *from orders;
Select *from products;
Select p.product_id, P.product_name, sum(o.quantity) as Prodcut_quantity from
products p left join orders o on o.product_id = p.product_id 
group by p.product_id, P.product_name;
