CREATE SCHEMA s8b33;
USE s8b33;
CREATE TABLE employees (
employee_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
salary DECIMAL(10,2) NOT NULL
);
INSERT INTO employees (employee_id, full_name, salary)
VALUES
('NV001', 'Nguyen Van An', 12000000),
('NV002', 'Tran Thi Binh', 15000000),
('NV003', 'Le Van Cuong', 10000000);
DELIMITER //
CREATE PROCEDURE sp_get_avg_salary(OUT avg_salary DECIMAL(10,2))
BEGIN
SELECT AVG(salary) INTO avg_salary FROM employees;
END //
DELIMITER ;
CALL sp_get_avg_salary(@avg_salary);
SELECT @avg_salary;