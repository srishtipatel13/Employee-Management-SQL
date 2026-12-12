USE employee_management;

-- Demonstrate a transaction. ROLLBACK cancels the test update.
START TRANSACTION;

UPDATE salaries
SET base_salary = base_salary + 1000
WHERE employee_id = 1;

SELECT * FROM salaries WHERE employee_id = 1;

ROLLBACK;

-- Run this separately only when you intend to save a change:
-- START TRANSACTION;
-- UPDATE salaries SET base_salary = base_salary + 1000 WHERE employee_id = 1;
-- COMMIT;
