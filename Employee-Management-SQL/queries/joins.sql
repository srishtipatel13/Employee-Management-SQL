USE employee_management;

-- 1. Employees with their department names.
SELECT e.employee_id, CONCAT(e.first_name,' ',e.last_name) AS employee_name,
       d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- 2. Include departments even if they have no employees.
SELECT d.department_name, e.employee_id, e.first_name, e.last_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id;

-- 3. Employees with their current salary details.
SELECT e.employee_id, e.first_name, e.last_name,
       s.base_salary, s.bonus
FROM employees e
INNER JOIN salaries s ON e.employee_id = s.employee_id;

-- 4. Attendance summary for each employee.
SELECT e.employee_id, e.first_name,
       SUM(a.status = 'PRESENT') AS present_days,
       SUM(a.status = 'ABSENT') AS absent_days,
       SUM(a.status = 'LEAVE') AS leave_days
FROM employees e
LEFT JOIN attendance a ON e.employee_id = a.employee_id
GROUP BY e.employee_id, e.first_name;
