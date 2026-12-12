USE employee_management;

CREATE OR REPLACE VIEW employee_salary_directory AS
SELECT e.employee_id,
       CONCAT(e.first_name,' ',e.last_name) AS employee_name,
       e.job_title, d.department_name,
       s.base_salary, s.bonus
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN salaries s ON e.employee_id = s.employee_id;

-- Query the view.
SELECT * FROM employee_salary_directory;
