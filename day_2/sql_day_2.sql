use sql_hr;
create table sql_hr.emp_info
(
name varchar(50),
age int,
department varchar(50),
salary int
);
insert into sql_hr.emp_info (name,age,department,salary)
values 
('andrew',20,'finance',50000),
('brian',22,'finance',50000),
('charles',28,'finance',20000),
('daniel',26,'sales',30000),
('ethon',22,'sales',20000);

SELECT name, age, department, salary,
       AVG(salary) OVER (
           PARTITION BY department
       ) AS avg_salary
FROM sql_hr.emp_info;

SELECT name, department, salary,
       RANK() OVER (
           PARTITION BY department
           ORDER BY salary DESC
       ) AS emp_rank
FROM sql_hr.emp_info;

SELECT name, department, salary,
       DENSE_RANK() OVER (
           PARTITION BY department
           ORDER BY salary DESC
       ) AS emp_dense_rank
FROM sql_hr.emp_info;

SELECT name, department, salary,
       ROW_NUMBER() OVER (
           PARTITION BY department
           ORDER BY salary DESC, name ASC
       ) AS emp_row_no
FROM sql_hr.emp_info;

SELECT name, department, salary,
       PERCENT_RANK() OVER (
           PARTITION BY department
           ORDER BY salary DESC
       ) AS emp_percent_rank
FROM sql_hr.emp_info;
select *
from sql_hr.emp_info;
use sql_hr;
select *
from emp_info e;
select *,
lag(salary) over(partition by department order by age) as prev_salary,
lead(salary) over(partition by department order by age) as next_salary
from emp_info;
select *
from employees;
use sql_hr;
create table emp_demo
(
emp_id int,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
salary int,
manager_id int 
);
select *
from emp_demo;
Truncate table emp_demo;
insert into emp_demo (emp_id,first_name,last_name,department,salary,manager_id)
values 
(1,'michael','anderson','IT',75000,default),
(2,'emily','johnson','hr',60000,1),
(3,'daniel','william','finance',55000,1),
(4,'sofia','miller','IT',72000,2),
(5,'ethan','brown','hr',50000,2);
WITH avg_salary_by_dept AS (
    SELECT department, AVG(salary) AS avg_salary
    FROM emp_demo
    GROUP BY department
)
SELECT *
FROM avg_salary_by_dept;


WITH RECURSIVE cte_reports(
    emp_id,
    first_name,
    last_name,
    manager_id,
    emp_level
) AS (
    SELECT emp_id,
           first_name,
           last_name,
           manager_id,
           1
    FROM emp_demo
    WHERE manager_id IS NULL

    UNION ALL

    SELECT e.emp_id,
           e.first_name,
           e.last_name,
           e.manager_id,
           r.emp_level + 1
    FROM emp_demo e
    INNER JOIN cte_reports r
        ON e.manager_id = r.emp_id
)
SELECT CONCAT_WS (' ', first_name, last_name) AS full_name,
       emp_level,
       (
           SELECT CONCAT_WS (' ', first_name, last_name)
           FROM emp_demo
           WHERE emp_id = cte_reports.manager_id
       ) AS manager
FROM cte_reports
ORDER BY emp_level, manager_id;

SELECT name, salary,
CASE
    WHEN salary > 70000 THEN 'High Salary'
    WHEN salary BETWEEN 50000 AND 70000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS salary_category
FROM emp_demo;

SELECT name, department,
CASE
    WHEN department = 'IT' THEN 'Technical Team'
    WHEN department = 'HR' THEN 'Human Resources'
    ELSE 'Other Department'
END AS dept_label
FROM emp_demo;

SELECT first_name, salary
FROM emp_demo
ORDER BY
CASE
    WHEN salary >= 70000 THEN 1
    WHEN salary >= 50000 THEN 2
    ELSE 3
END;
  
CREATE TABLE sql_hr.users (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    updated_at DATETIME
);
select *
from sql_hr.users;
insert into sql_hr.users (id,name,email,updated_at)
values (1,'ashar','ashar@gmail',null);
use sql_hr;
delimiter //
drop trigger if exists
update_timestamp//
CREATE TRIGGER update_timestamp
before insert on users
for each row
BEGIN
    if
    new.updated_at is null then
    set new.updated_at= now();
    end if;
end //
delimiter ;
insert into sql_hr.users (id,name,email,updated_at)
values (2,'ahmar','ahmar@gmail',null);
select*
from sql_hr.users;
    




