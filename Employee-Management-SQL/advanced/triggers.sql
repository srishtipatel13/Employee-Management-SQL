USE employee_management;

-- Keep an audit trail whenever an employee's base salary changes.
CREATE TABLE salary_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    salary_id INT NOT NULL,
    old_salary DECIMAL(10,2) NOT NULL,
    new_salary DECIMAL(10,2) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER trg_salary_update_audit
AFTER UPDATE ON salaries
FOR EACH ROW
BEGIN
    IF OLD.base_salary <> NEW.base_salary THEN
        INSERT INTO salary_audit (salary_id, old_salary, new_salary)
        VALUES (OLD.salary_id, OLD.base_salary, NEW.base_salary);
    END IF;
END //

DELIMITER ;

-- Test:
-- UPDATE salaries SET base_salary = 67000 WHERE employee_id = 1;
-- SELECT * FROM salary_audit;
