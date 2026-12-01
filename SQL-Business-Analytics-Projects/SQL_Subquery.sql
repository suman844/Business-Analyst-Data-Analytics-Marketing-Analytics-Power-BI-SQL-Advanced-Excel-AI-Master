Create database subquery;
Use subquery;
CREATE TABLE departments (

    department_id INT PRIMARY KEY,

    department_name VARCHAR(50),

    location VARCHAR(50)

);
INSERT INTO departments
(department_id, department_name, location)
VALUES
(10, 'Finance', 'Bangalore'),
(20, 'IT', 'Bangalore'),
(30, 'HR', 'Mumbai'),
(40, 'Sales', 'Delhi'),
(50, 'Marketing', 'Pune');
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary INT,
    manager_id INT,
    experience INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
INSERT INTO employees
(employee_id, employee_name, department_id, salary, manager_id, experience)
VALUES
(101, 'Akash', 20, 90000, 106, 5),
(102, 'Rahul', 20, 75000, 106, 3),
(103, 'Priya', 10, 85000, 108, 4),
(104, 'Neha', 10, 65000, 108, 2),
(105, 'Rohit', 30, 60000, 109, 3),
(106, 'Amit', 20, 120000, NULL, 10),
(107, 'Sneha', 40, 95000, 110, 6),
(108, 'Vikas', 10, 110000, NULL, 9),
(109, 'Karan', 30, 100000, NULL, 8),
(110, 'Manish', 40, 130000, NULL, 12),
(111, 'Pooja', 50, 70000, 112, 2),
(112, 'Nitin', 50, 105000, NULL, 7);
Select *from employees;
Select *from departments;
--- Query 1 — Compare each employee's salary with the overall average
select *from employees where salary > (select avg(salary) from employees);
Select salary, max(salary) from employees group by salary; 
select *from employees where salary = (select max(salary) from employees);
Select *from employees where salary = (select min(salary) from employees); 
select *from employees where salary >(select salary from employees 
where employee_name = 'Rahul');
Select *from employees where department_id = (select department_id from departments 
where department_name = 'IT'); 
Select *from employees where department_id = (select department_id from employees
where employee_name ='Akash');
Select *from employees where department_id IN  (select department_id from departments 
where location = 'Mumbai');
Select *from employees where department_id =  (select department_id from departments 
where location = 'Mumbai');
Select *from employees where department_id IN (select department_id from departments
where location ='Bangalore'); 
Select *from employees where department_id in ( select department_id
from employees group by department_id having avg(salary) > 80000);
select *from departmenTs;
select *from employees where department_id not in ( select department_id from departments
 where location = 'Bangalore');
