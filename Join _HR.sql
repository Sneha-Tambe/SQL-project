use hr;

-- 1 from the following tables,write a SQL query to find the first name,last name,department number, and department name for each employee

select E.first_name,E.last_name,E.department_id,D.department_name
from employees E 
JOIN departments D
on E.depeparment_id=D.department_id;


 -- 2 from the following table,write a SQL query to find the first name,last name,salary,and job grade for all employees
 
 select E.first_name,E.last_name,E.salary
 J.start_date
 from employees E 
 join job history J
 on E.Employee_ID=J.Employee_ID;
 
 -- 3 From the following tables,write a SQL query to find those employees whose first name contains the letter 'z'. Return first name,last name,department,city
 -- and state proviance.
 
 select E.first_name, E.last_name, departments, city, state proviance
 from employees E 
 join departments D
 on E.department_id=D.department_id
 join locations L
 on 


-- 4 from the following tables write a SQL query to find all departments,including those without employees.return fisrt name,last name,department id,department_name.

select E.first_name,E.last_name,E.department,E.department_name
 E.employee_id
 from employees E 
 Left join department D
 on E.Employee_ID=D.Employee_ID;
 
 -- 5 from the following table,write a SQL query to find the employees who earn less than the employee of ID 182.Return first name,last name and salary.
 
 select E.first_name,E.last_name,E.salay;
 
 
 -- self join
 select E.first_name,E.last_name,E.salary
 from employees E
 join employees s
 on E.salary <S.salary
 AND S.employee_id =182;
 
 -- 19. From the following table, write a SQL query to calculate the average salary of employees for each job title.

select avg(e.salary) as avg_salary,j.job_title
from employees E
join jobs J
on E.job_id= J.job_id
group by J.job_title;

-- 20. From the following table, write a SQL query to find the employees who earn $12000 or more. Return employee ID, starting date, end date, job ID and department ID.

select E.employee_id,JH.start_date,JH.end_date,E.department_id
from employees E
join job_history JH
on E.employee_id = JH.employee_id
AND E.salary >=12000;

-- 22.From the following tables, write a SQL query to find the department name, full name (first and last name) of the manager and their city.
 
 select D.department_name,concat(E.first_name,'  ',E.last_name) as full_name,L.city
 from employees E
 join departments D
 on  D.manager_id =E.employee_id
 join locations L
 on D.location_id=L.location_id;
 
 -- 21.From the following tables, write a SQL query to find out which departments have at least two employees.
 -- Group the result set on country name and city. Return country name, city, and number.
 
SELECT C.country_name, L.city, COUNT(D.department_id)
FROM countries C
JOIN locations L USING (country_id) 
JOIN departments D USING (location_id) 
WHERE department_id IN 
    (SELECT department_id 
     FROM employees 
     GROUP BY department_id 
     HAVING COUNT(department_id) >= 2)
GROUP BY country_name, city;

-- 23.From the following tables, write a SQL query to calculate the number of days worked by employees in a department of ID 80.
--  Return employee ID, job title, number of days worked.

select E.employee_id,J.job_title
from employees E
