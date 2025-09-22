create database sneha;
use sneha;
create table student(ID INT PRIMARY KEY,
S_NAME VARCHAR(20),
PHONENO bigint,
emailid VARCHAR(40));

SELECT * FROM STUDENT;

INSERT INTO STUDENT(ID,S_NAME,PHONENO,emailid)
VALUES(01,'AYUSH',9800743268,'AYUSHH@GMAIL.COM'),
(02,'NAINA',3987187501,'NAINA@GMAIL.COM'),
(03,'MAYA',9990000786,'MAYA@555@GMAIL.COM');

SELECT S_NAME,PHONENO FROM STUDENT;

-------------------- Alter command -------------------
alter table student add unique(s_name);

alter table student add column(employee_designation varchar(20)not null);

-- rename the column --
Alter Table student change employee_designation employee_designation_new varchar(255);

---------------- how to change the datatype of a particular column -------------------------
alter table student modify column employee_designation_new varchar(255) ;

---------- alter table student add column sdf varchar(12) default="ahmedabad"; ------------------

alter table student drop column s_name;

create table Customers2(
  customer_id INT,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email TEXT,
  price DECIMAL(10,2),
  weight FLOAT,
  order_date DATE,
  order_time TIME,
  order_timestamp TIMESTAMP,
  is_active BOOLEAN
  );
  
  INSERT INTO Customers2 (customer_id,first_name,last_name, email,price,weight,order_date,order_time,order_timestamp,is_active)
  VALUES
  (1,'John','Doe','johndoe@gmail.com',100.50,75.5,'2023-09-16','10:30:00','2023-09-16 10:30:00',True),
  (2,'Jane','Smith','janesmith@gmail.com',75.25,60.2,'2023-09-17','14:45:00','2023-09-17 14:45:00',True),
  (3,'Bob','Johnson','bobjohnson@gmail.com',200.50,90.0,'2023-09-18','9:15:00','2023-09-18 9:15:00',False);
  
  Truncate table Customers2;
  
  select * from Customers2;
  
  drop table Customers2;
 
 ------- drop database sneha; --------
 
 --- update---
 update Customers2 set email='jsmith@hgmail.com' where customer_id=2;
 
update student 
set s_name="MAYYA"
where id=3;

delete from student
where id=2;

create table emp
(emp_id int,
emp_name varchar(20),
dates varchar(30),
working_hr int,
emp_salary int );

insert into emp(emp_id,emp_name,dates,working_hr,emp_salary )
values(1,'NEHA','16-07-2023',6,30000),
(2,'MAYANK','16-07-2023',8,50000),
(3,'MEERA','16-07-2023',7,60000),
(1,'NEHA','17-07-2023',5,30000),
(2,'MAYANK','17-07-2023',7,50000),
(3,'MEERA','17-07-2023',6,60000),
(1,'NEHA','18-07-2023',8,30000),
(2,'MAYANK','18-07-2023',9,50000),
(3,'MEERA','18-07-2023',4,60000);

select * from emp;

--- GROUP BY, HAVING CLAUSE, AGGREGATE FUNCTION --
SELECT dates,SUM(EMP_SALARY) FROM EMP GROUP BY DATES;
 
 SELECT EMP_NAME,WORKING_HR
 FROM EMP WHERE WORKING_HR>4;
 
 ---- RETREIVE MINIMUM WORKING HOUR OF EACH EMPLOYEE----
 SELECT EMP_NAME,MIN(WORKING_HR) AS MINI_HR FROM EMP GROUP BY EMP_NAME;

---- RETREIVE TOTAL WORKING HOUR OF EACH EMPLOYEE----
 SELECT EMP_NAME,SUM(WORKING_HR) AS TOTAL_HR FROM EMP GROUP BY EMP_NAME;

---- RETREIVE EMP NAME WHOSE TOTAL WORKING HOUR IS>20 EMPLOYEE----
SELECT EMP_NAME,SUM(WORKING_HR) AS TOTAL FROM emp
GROUP BY EMP_NAME HAVING SUM(WORKING_HR) >=20;

SELECT EMP_NAME,SUM(EMP_SALARY) AS TOTAL_SALARY FROM EMP GROUP BY EMP_NAME HAVING TOTAL_SALARY >90000;

SELECT EMP_NAME,EMP_SALARY FROM EMP ORDER BY EMP_SALARY DESC LIMIT 1 OFFSET 2;

SELECT * from emp
order by rand()
limit 5;  ---- Retrives 5 random rows

TRUNCATE TABLE EMP;

SELECT * FROM EMP;

insert into emp(emp_id,emp_name,dates,working_hr,emp_salary )
values(1,'NEHA','16-07-2023',6,30000),
(2,'MAYANK','16-07-2023',8,50000),
(3,'MEERA','16-07-2023',7,NULL),
(1,'NEHA','17-07-2023',5,30000),
(2,'MAYANK','17-07-2023',7,null),
(3,'MEERA','17-07-2023',6,60000),
(1,'NEHA','18-07-2023',8,30000),
(2,'MAYANK','18-07-2023',9,null),
(3,'MEERA','18-07-2023',4,60000);

SELECT * FROM emp
WHERE EMP_SALARY IS NULL;

SELECT * FROM emp
WHERE EMP_SALARY IS NOT NULL;

---- N% IT SHOWS THAT IT HAS OTHER CHARCTERS AFTER N
SELECT * FROM emp
WHERE EMP_NAME LIKE 'N%';

---- %A IT SHOWS THAT IT HAS OTHER CHARCTERS BEFORE A
SELECT * FROM emp
WHERE EMP_NAME LIKE '%A';

SELECT * FROM emp
WHERE EMP_NAME LIKE '%EE%';

