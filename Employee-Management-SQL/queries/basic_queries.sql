USE employee_management;

-- 1. Display all active employees.
SELECT * FROM employees WHERE employment_status = 'ACTIVE';

-- 2. Find employees hired after 1 January 2022.
SELECT first_name, last_name, hire_date
FROM employees
WHERE hire_date > '2022-01-01'
ORDER BY hire_date;

-- 3. Update an employee's job title.
UPDATE employees
SET job_title = 'Senior Software Engineer'
WHERE employee_id = 1;

-- 4. Find employees whose names begin with 'A'.
SELECT * FROM employees WHERE first_name LIKE 'A%';

-- 5. Display the five highest base salaries.
SELECT employee_id, base_salary
FROM salaries
ORDER BY base_salary DESC
LIMIT 5;

-- 6. Count employees in the company.
SELECT COUNT(*) AS total_employees FROM employees;
