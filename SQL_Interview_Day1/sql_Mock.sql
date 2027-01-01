use sql_hr;
SELECT DISTINCT SALARY
FROM employees
ORDER BY SALARY DESC
LIMIT 1 offset 2 ;

select *
from (
select *, dense_rank() over (order by salary desc) as rnk
from employees
) t
where rnk = 3;

with ranked as 
(
select *, dense_rank() over (order by salary desc) 
as rnk
from employees
)
select * 
from ranked 
where rnk = 3;

DROP PROCEDURE IF EXISTS highestsalarydeptwise;

CREATE PROCEDURE highestsalarydeptwise()
SELECT job_title AS department, MAX(salary) AS highest_salary
FROM employees
GROUP BY job_title;

CALL highestsalarydeptwise();

SELECT job_title AS department, COUNT(*) AS total_employees
FROM employees
GROUP BY job_title;

CREATE TABLE Test_Employess LIKE employees;

INSERT INTO Test_Employess
SELECT * FROM employees LIMIT 10;

SELECT * FROM Test_Employess;

SELECT employee_id, first_name, salary,
       LAG(salary) OVER (ORDER BY employee_id) AS previous_salary,
       LEAD(salary) OVER (ORDER BY employee_id) AS next_salary
FROM employees;

-- Even
SELECT * FROM employees WHERE employee_id % 2 = 0;

-- Odd
SELECT * FROM employees WHERE employee_id % 2 <> 0;

SELECT job_title AS department, SUM(salary) AS total_salary
FROM employees
GROUP BY job_title;

SELECT first_name, last_name, COUNT(*) AS duplicate_count
FROM employees
GROUP BY first_name, last_name
HAVING COUNT(*) > 1;

SELECT e.employee_id,
       CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
       CONCAT(m.first_name, ' ', m.last_name) AS manager_name
FROM employees e
LEFT JOIN employees m ON e.reports_to = m.employee_id;


SELECT e.employee_id, e.first_name AS employee_name, e.salary AS emp_salary,
       m.first_name AS manager_name, m.salary AS manager_salary
FROM employees e
JOIN employees m ON e.reports_to = m.employee_id
WHERE e.salary > m.salary;