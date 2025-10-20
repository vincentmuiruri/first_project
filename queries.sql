-- SQLite
-- Query 1: Select all employees
SELECT DISTINCT(name) FROM employees;

-- Query 2: Employees with salary > 70000
SELECT name, department, salary 
FROM employees 
WHERE salary > 70000 
ORDER BY salary DESC;

-- Query 3: Count employees by department
SELECT 
    department, 
    COUNT(*) as employee_count,
    AVG(salary) as avg_salary
FROM employees 
GROUP BY department;

-- Query 4: Join employees with departments
SELECT 
    e.name,
    e.department,
    e.salary,
    d.manager
FROM employees e
JOIN departments d ON e.department = d.department_name;

-- Query 5: Update a record
UPDATE employees 
SET salary = 72000 
WHERE name = 'Mike Johnson';

-- Verify the update
