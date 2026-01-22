STEP 1: Create Table
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    age INT
);
 STEP 2: Insert Data.
INSERT INTO employees VALUES
(1, 'Rohit', 'IT', 45000, 'Delhi', 25),
(2, 'Simran', 'HR', 38000, 'Bhopal', 28),
(3, 'Ankit', 'IT', 52000, 'Indore', 30),
(4, 'Neha', 'Finance', 60000, 'Mumbai', 32),
(5, 'Aman', 'HR', 35000, 'Delhi', 24),
(6, 'Pooja', 'IT', 48000, 'Jaipur', 27);
#Q1. Display all records from employees table.
SELECT * FROM employees;
Output:

1 Rohit   IT       45000 Delhi   25
2 Simran HR       38000 Bhopal  28
3 Ankit  IT       52000 Indore  30
4 Neha   Finance  60000 Mumbai  32
5 Aman   HR       35000 Delhi   24
6 Pooja  IT       48000 Jaipur  27
#Q2. Display employee name, department, and salary.
SELECT emp_name, department, salary FROM employees;
Output:


Rohit   IT       45000
Simran HR       38000
Ankit  IT       52000
Neha   Finance  60000
Aman   HR       35000
Pooja  IT       48000
#3. Display employees who work in IT department.
SELECT * FROM employees WHERE department='IT';
Output:

Rohit  IT 45000 Delhi 25
Ankit  IT 52000 Indore 30
Pooja  IT 48000 Jaipur 27
#Q4. Display employees whose salary > 45000.
SELECT * FROM employees WHERE salary > 45000;
Output:

Ankit  IT 52000 Indore 30
Neha   Finance 60000 Mumbai 32
Pooja  IT 48000 Jaipur 27
#5. Display employees from Delhi.
SELECT * FROM employees WHERE city='Delhi';
Output:

Rohit IT 45000 Delhi 25
Aman  HR 35000 Delhi 24
#Q6. Display employees with salary between 40000 and 55000.
SELECT * FROM employees
WHERE salary BETWEEN 40000 AND 55000;
Output:

Rohit IT 45000 Delhi 25
Ankit IT 52000 Indore 30
Pooja IT 48000 Jaipur 27
#Q7. Display employees whose age ≥ 28
SELECT * FROM employees WHERE age >= 28;
Output:

Simran HR 38000 Bhopal 28
Ankit IT 52000 Indore 30
Neha Finance 60000 Mumbai 32
#Q8. Display employees NOT from Delhi.
SELECT * FROM employees WHERE city != 'Delhi';
Output:

Simran HR Bhopal
Ankit IT Indore
Neha Finance Mumbai
Pooja IT Jaipur
#Q9. Display employees sorted by salary (ASC).
SELECT * FROM employees ORDER BY salary ASC;
Output:

Aman 35000
Simran 38000
Rohit 45000
Pooja 48000
Ankit 52000
Neha 60000
#Q10. Display employees sorted by age (DESC).
SELECT * FROM employees ORDER BY age DESC;
Output:

Neha 32
Ankit 30
Simran 28
Pooja 27
Rohit 25
Aman 24
#11. IT employees with salary > 45000.
SELECT * FROM employees
WHERE department='IT' AND salary > 45000;
Output:

Ankit IT 52000
Pooja IT 48000
#12. Employees from Delhi OR Mumbai.
SELECT * FROM employees
WHERE city='Delhi' OR city='Mumbai';
Output:


Rohit Delhi
Aman Delhi
Neha Mumbai
#Q13. Employees whose name starts with 'A'.
SELECT * FROM employees WHERE emp_name LIKE 'A%';
Output:

Ankit IT
Aman HR
#Q14. Employees with salary < 40000.
SELECT * FROM employees WHERE salary < 40000;
Output:

Simran HR 38000
Aman HR 35000
