USE employee_management;

-- 1. Employees earning more than the company average salary.
SELECT e.employee_id, e.first_name, e.last_name, s.base_salary
FROM employees e
JOIN salaries s ON e.employee_id = s.employee_id
WHERE s.base_salary > (SELECT AVG(base_salary) FROM salaries);

-- 2. Employee(s) with the second-highest distinct base salary.
SELECT employee_id, base_salary
FROM salaries
WHERE base_salary = (
    SELECT MAX(base_salary)
    FROM salaries
    WHERE base_salary < (SELECT MAX(base_salary) FROM salaries)
);

-- 3. Departments with more than one employee.
SELECT department_id, department_name
FROM departments
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING COUNT(*) > 1
);
