Create database employees;
use employees;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    salary INT
);
INSERT INTO employees
(emp_id, name, dept_id, salary)
VALUES
(101, 'Akash', 10, 70000),
(102, 'Ravi', 20, 80000),
(103, 'Neha', 10, 60000),
(104, 'Priya', 30, 65000),
(105, 'Rahul', 20, 90000);
Select *from employees; 
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    department VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO departments
(dept_id, department, location)
VALUES
(10, 'IT', 'Delhi'),
(20, 'Finance', 'Mumbai'),
(30, 'HR', 'Jaipur'),
(40, 'Marketing', 'Pune');
Select *from employees; 
Select *from departments; 
Select e.name, d.department from employees e  
inner join departments d on e.dept_id=d.dept_id; 
Select e.name, d.location from employees e
inner join departments d on e.dept_id=d.dept_id; 
CREATE TABLE employees_1 (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    salary INT
);
 INSERT INTO employees_1 (emp_id, name, dept_id, salary)
VALUES
(101, 'Akash', 10, 70000),
(102, 'Ravi', 20, 80000),
(103, 'Neha', 10, 60000),
(104, 'Priya', 30, 65000),
(105, 'Rahul', 20, 90000),
(106, 'Karan', 40, 55000),
(107, 'Anjali', 10, 75000),
(108, 'Vikas', 30, 72000);
 CREATE TABLE departments_1 (
    dept_id INT PRIMARY KEY,
    department VARCHAR(50),
    location VARCHAR(50)
);

 INSERT INTO departments_1 (dept_id, department, location)
VALUES
(10, 'IT', 'Delhi'),
(20, 'Finance', 'Mumbai'),
(30, 'HR', 'Jaipur'),
(40, 'Marketing', 'Pune'),
(50, 'Sales', 'Bangalore');
Select *from employees_1;
Select *from departments_1;
Select e.emp_id, e.name, e.salary, d.department from employees_1 
inner join departments_1 d on e.dept_id=d.dept_id;
Select e.emp_id, e.name, d.department  from employees_1 e 
inner join departments_1 d on e.dept_id=d.dept_id where d.department ='IT';
Select e.name, e.salary, d.department from employees_1 e 
inner join departments_1 d on e.dept_id=d.dept_id where salary >=70000; 
Select e.name, e.salary, d.department from employees_1 e 
inner join departments_1 d on e.dept_id=d.dept_id order by e.salary desc;
select d.department, count(e.emp_id) as Emp_count from employees_1 e inner join
departments_1 d on e.dept_id=d.dept_id group by d.department; 
Select d.department, avg(e.salary) as AVG_salary
 from employees_1 e inner join departments_1 d on
e.dept_id=d.dept_id group by d.department; 
Select d.department, count(*) as Total_employees, avg(salary) as Avg_salary, sum(e.salary)
as Total_salary from employees_1 e inner join departments_1 d on e.dept_id=d.dept_id
group by d.department; 