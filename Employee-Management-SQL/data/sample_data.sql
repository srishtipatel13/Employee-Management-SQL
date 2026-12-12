USE employee_management;

INSERT INTO departments (department_name, location) VALUES
('Engineering','Bengaluru'),
('Human Resources','Pune'),
('Finance','Mumbai'),
('Sales','Delhi'),
('Data Analytics','Hyderabad');

INSERT INTO employees
(first_name,last_name,email,phone,hire_date,job_title,department_id) VALUES
('Aarav','Sharma','aarav.sharma@example.com','9000000001','2022-03-14','Software Engineer',1),
('Diya','Verma','diya.verma@example.com','9000000002','2021-07-19','HR Executive',2),
('Kabir','Mehta','kabir.mehta@example.com','9000000003','2020-01-06','Financial Analyst',3),
('Ananya','Rao','ananya.rao@example.com','9000000004','2023-05-22','Sales Associate',4),
('Ishaan','Gupta','ishaan.gupta@example.com','9000000005','2022-11-01','Data Analyst',5),
('Meera','Nair','meera.nair@example.com','9000000006','2019-09-16','Senior Developer',1),
('Rohan','Das','rohan.das@example.com','9000000007','2024-02-12','Recruiter',2),
('Sara','Khan','sara.khan@example.com','9000000008','2021-12-03','Accountant',3),
('Vivaan','Patel','vivaan.patel@example.com','9000000009','2023-08-28','Sales Manager',4),
('Tara','Iyer','tara.iyer@example.com','9000000010','2020-06-15','BI Analyst',5);

INSERT INTO salaries (employee_id,base_salary,bonus,effective_from) VALUES
(1,65000,5000,'2025-01-01'),
(2,48000,3000,'2025-01-01'),
(3,72000,7000,'2025-01-01'),
(4,42000,2500,'2025-01-01'),
(5,68000,6000,'2025-01-01'),
(6,95000,10000,'2025-01-01'),
(7,45000,2000,'2025-01-01'),
(8,55000,3500,'2025-01-01'),
(9,80000,8000,'2025-01-01'),
(10,76000,6500,'2025-01-01');

INSERT INTO attendance (employee_id,attendance_date,status) VALUES
(1,'2025-01-01','PRESENT'),(1,'2025-01-02','PRESENT'),(1,'2025-01-03','ABSENT'),
(2,'2025-01-01','PRESENT'),(2,'2025-01-02','LEAVE'),(2,'2025-01-03','PRESENT'),
(3,'2025-01-01','PRESENT'),(3,'2025-01-02','PRESENT'),(3,'2025-01-03','PRESENT'),
(4,'2025-01-01','ABSENT'),(4,'2025-01-02','PRESENT'),(4,'2025-01-03','PRESENT'),
(5,'2025-01-01','PRESENT'),(5,'2025-01-02','PRESENT'),(5,'2025-01-03','LEAVE'),
(6,'2025-01-01','PRESENT'),(6,'2025-01-02','PRESENT'),(6,'2025-01-03','PRESENT'),
(7,'2025-01-01','PRESENT'),(7,'2025-01-02','ABSENT'),(7,'2025-01-03','PRESENT'),
(8,'2025-01-01','PRESENT'),(8,'2025-01-02','PRESENT'),(8,'2025-01-03','PRESENT'),
(9,'2025-01-01','PRESENT'),(9,'2025-01-02','PRESENT'),(9,'2025-01-03','ABSENT'),
(10,'2025-01-01','PRESENT'),(10,'2025-01-02','PRESENT'),(10,'2025-01-03','PRESENT');
