USE employee_management;

DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN p_department_id INT)
BEGIN
    SELECT employee_id, first_name, last_name, job_title
    FROM employees
    WHERE department_id = p_department_id
      AND employment_status = 'ACTIVE'
    ORDER BY last_name, first_name;
END //

DELIMITER ;

-- Example: CALL GetEmployeesByDepartment(1);
