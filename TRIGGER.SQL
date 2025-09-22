CREATE TABLE emp (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hourly_pay DECIMAL(10, 2),
    job_title VARCHAR(50)
);

INSERT INTO emp (emp_id, first_name, last_name, hourly_pay, job_title) VALUES
(1, 'John', 'Doe', 20.50, 'Software Engineer'),
(2, 'Jane', 'Smith', 18.75, 'Data Analyst'),
(3, 'Michael', 'Johnson', 22.00, 'Project Manager'),
(4, 'Sarah', 'Williams', 19.25, 'HR Specialist'),
(5, 'Robert', 'Brown', 23.75, 'Marketing Manager');

ALTER TABLE EMP
ADD SALARY DECIMAL(10,2) AFTER HOURLY_PAY;

SELECT * FROM EMP;

UPDATE EMP
SET SALARY=HOURLY_PAY*2080;

SET SQL_SAFE_UPDATES=0;

DELIMITER //
CREATE TRIGGER UPDATE_SALARY
BEFORE UPDATE ON EMP FOR EACH ROW
BEGIN
 IF NEW.HOURLY_PAY <> OLD.HOURLY_PAY THEN 
 SET NEW.SALARY =NEW.HOURLY_PAY* 40*52;
 END IF;
 END;
 //
 DELIMITER ;

SHOW TRIGGERS ;

UPDATE EMP
SET HOURLY_PAY=80
WHERE EMP_ID=3;
