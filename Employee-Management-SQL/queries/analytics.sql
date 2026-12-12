USE employee_management;

-- 1. Average salary by department.
SELECT d.department_name, ROUND(AVG(s.base_salary),2) AS average_salary
FROM departments d
JOIN employees e ON d.department_id = e.department_id
JOIN salaries s ON e.employee_id = s.employee_id
GROUP BY d.department_id, d.department_name
ORDER BY average_salary DESC;

-- 2. Departments with average salary above 60000.
SELECT d.department_name, AVG(s.base_salary) AS average_salary
FROM departments d
JOIN employees e ON d.department_id = e.department_id
JOIN salaries s ON e.employee_id = s.employee_id
GROUP BY d.department_id, d.department_name
HAVING AVG(s.base_salary) > 60000;

-- 3. Total monthly salary liability (base salary + bonus).
SELECT SUM(base_salary + bonus) AS monthly_salary_liability
FROM salaries;

-- 4. Employees with attendance below 80% for the sample attendance period.
SELECT e.employee_id, e.first_name,
       ROUND(100.0 * SUM(a.status='PRESENT') / COUNT(a.attendance_id),2) AS attendance_percentage
FROM employees e
JOIN attendance a ON e.employee_id = a.employee_id
GROUP BY e.employee_id, e.first_name
HAVING attendance_percentage < 80;
