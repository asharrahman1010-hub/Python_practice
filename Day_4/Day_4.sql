use student;
CREATE TABLE Worker (
    WORKER_ID INT NOT NULL PRIMARY KEY,
    FIRST_NAME CHAR(25),
    LAST_NAME CHAR(25),
    SALARY INT,
    JOINING_DATE DATETIME,
    DEPARTMENT CHAR(25)
);

INSERT INTO Worker (WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) VALUES
    (1, 'Monika', 'Arora', 100000, '2021-02-20 09:00:00', 'HR'),
    (2, 'Niharika', 'Verma', 80000, '2021-06-11 09:00:00', 'Admin'),
    (3, 'Vishal', 'Singhal', 300000, '2021-02-20 09:00:00', 'HR'),
    (4, 'Amitabh', 'Singh', 500000, '2021-02-20 09:00:00', 'Admin'),
    (5, 'Vivek', 'Bhati', 500000, '2021-06-11 09:00:00', 'Admin'),
    (6, 'Vipul', 'Diwan', 200000, '2021-06-11 09:00:00', 'Account'),
    (7, 'Satish', 'Kumar', 75000, '2021-01-20 09:00:00', 'Account'),
    (8, 'Geetika', 'Chauhan', 90000, '2021-04-11 09:00:00', 'Admin');
    select *
    from worker;
    
    CREATE TABLE Bonus (
    WORKER_REF_ID INT,
    BONUS_AMOUNT INT,
    BONUS_DATE DATETIME,
    FOREIGN KEY (WORKER_REF_ID) REFERENCES Worker(WORKER_ID) ON DELETE CASCADE
);

INSERT INTO Bonus (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE) VALUES
    (1, 5000, '2023-02-20'),
    (2, 3000, '2023-06-11'),
    (3, 4000, '2023-02-20'),
    (1, 4500, '2023-02-20'),
    (2, 3500, '2023-06-11');
    
     select *
    from bonus;
    
    CREATE TABLE Title (
    WORKER_REF_ID INT,
    WORKER_TITLE CHAR(25),
    AFFECTED_FROM DATETIME,
    FOREIGN KEY (WORKER_REF_ID) REFERENCES Worker(WORKER_ID) ON DELETE CASCADE
);

INSERT INTO Title (WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES
    (1, 'Manager', '2023-02-20 00:00:00'),
    (2, 'Executive', '2023-06-11 00:00:00'),
    (8, 'Executive', '2023-06-11 00:00:00'),
    (5, 'Manager', '2023-06-11 00:00:00'),
    (4, 'Asst. Manager', '2023-06-11 00:00:00'),
    (7, 'Executive', '2023-06-11 00:00:00'),
    (6, 'Lead', '2023-06-11 00:00:00'),
    (3, 'Lead', '2023-06-11 00:00:00');
      select *
    from title;
    select first_name as worker_name
    from worker;
    
    select upper(first_name) 
    from worker;
    
    select distinct department 
    from worker;
    
    Select substring(FIRST_NAME,1,3) from Worker;
    
    SELECT INSTR(FIRST_NAME, 'a') 
    FROM Worker 
    WHERE FIRST_NAME = 'Amitabh';
    
    Select RTRIM(FIRST_NAME) from Worker;
    
    Select LTRIM(DEPARTMENT) from Worker;
    
    SELECT DISTINCT DEPARTMENT, LENGTH(DEPARTMENT) AS Department_Length 
    FROM Worker;
    
    Select REPLACE(FIRST_NAME,'a','A')
    from Worker;
    
    SELECT concat ('    ',FIRST_NAME , LAST_NAME) AS COMPLETE_NAME 
    FROM Worker;
    Select * from Worker
    order by FIRST_NAME asc;
    
    Select * from Worker 
    order by FIRST_NAME asc, DEPARTMENT desc;
    Select * from Worker 
    where FIRST_NAME in ('Vipul','Satish');
    Select * from Worker 
    where FIRST_NAME not in ('Vipul','Satish');
    Select * 
    from Worker
    where DEPARTMENT like 'Admin%';
    
    Select * from Worker
    where FIRST_NAME like '%a';
    
    Select * from Worker 
    where 
    FIRST_NAME like '_____h' AND LENGTH (FIRST_NAME) = 6;
    
    Select * from Worker 
    where SALARY between 100000 and 500000;
    
    SELECT * FROM Worker 
    WHERE year(joining_DATE)=2021 
    AND month(JOINING_DATE) = 2;
    SELECT COUNT(*) FROM Worker
    WHERE DEPARTMENT = 'Admin';
    SELECT concat (' ',FIRST_NAME,LAST_NAME) AS Worker_Name, Salary 
    FROM Worker 
    WHERE Salary BETWEEN 50000 AND 100000;
    SELECT DEPARTMENT, count(WORKER_ID) No_Of_Workers
    FROM Worker 
    GROUP BY DEPARTMENT
    ORDER BY No_Of_Workers DESC;
    SELECT DISTINCT W.FIRST_NAME, T.WORKER_TITLE 
    FROM Worker W 
    INNER JOIN Title T 
    ON W.WORKER_ID = T.WORKER_REF_ID AND T.WORKER_TITLE in ('Manager');
    SELECT WORKER_TITLE, AFFECTED_FROM, COUNT(*) 
    FROM Title 
    GROUP BY WORKER_TITLE, AFFECTED_FROM 
    HAVING COUNT(*) > 1;
    SELECT * FROM Worker 
    WHERE WORKER_ID % 2 <> 0;
    SELECT * FROM Worker
    WHERE WORKER_ID % 2 = 0;
    CREATE TABLE WorkerClone AS SELECT * FROM Worker;
    SELECT * FROM Worker INTERSECT SELECT * FROM WorkerClone;
    SELECT * FROM Worker EXCEPT SELECT * FROM WorkerClone;
    SELECT CURRENT_TIMESTAMP;
    SELECT *
    FROM Worker
    ORDER BY SALARY DESC
    LIMIT 10;        
    SELECT DISTINCT SALARY
    FROM Worker
    ORDER BY SALARY DESC
    LIMIT 1 OFFSET 4;
    SELECT Salary FROM 
    Worker W1 WHERE 4 = (SELECT COUNT(DISTINCT W2.Salary) 
    FROM Worker W2 WHERE W2.Salary >= W1.Salary);
    SELECT distinct W.WORKER_ID, W.FIRST_NAME, W.Salary
    from Worker W, Worker W1 where W.Salary = W1.Salary 
    and W.WORKER_ID != W1.WORKER_ID;
    SELECT max(Salary) from Worker where Salary not in (Select max(Salary) from Worker);
    SELECT FIRST_NAME, DEPARTMENT 
    from Worker W where W.DEPARTMENT='HR' 
    union all select FIRST_NAME, DEPARTMENT 
    from Worker W1 
    where W1.DEPARTMENT='HR';
    SELECT * FROM Worker
    INTERSECT
    SELECT * FROM WorkerClone;
    SELECT w.*
    FROM Worker w
    INNER JOIN WorkerClone wc ON w.WORKER_ID = wc.WORKER_ID;
    SELECT * FROM WORKER WHERE WORKER_ID <= (SELECT count(WORKER_ID)/2 from Worker);
    SELECT DEPARTMENT, COUNT(WORKER_ID) as 'Number of Workers' FROM Worker GROUP BY DEPARTMENT HAVING COUNT(WORKER_ID) < 5;
    SELECT DEPARTMENT, COUNT(DEPARTMENT) as 'Number of Workers' FROM Worker GROUP BY DEPARTMENT;
    Select * from Worker where WORKER_ID = (SELECT max(WORKER_ID) from Worker);
    Select * from Worker where WORKER_ID = (SELECT min(WORKER_ID) from Worker);
    SELECT * FROM Worker ORDER BY WORKER_ID DESC LIMIT 5;
    SELECT t.DEPARTMENT, t.FIRST_NAME, t.Salary from (SELECT max(Salary) as TotalSalary, DEPARTMENT
    from Worker group by DEPARTMENT) as TempNew
    Inner Join Worker t 
    on TempNew.DEPARTMENT = t.DEPARTMENT and TempNew.TotalSalary = t.Salary;
    SELECT distinct Salary from Worker a 
    WHERE 3 >= (SELECT count(distinct Salary) 
    from Worker b WHERE a.Salary <= b.Salary) 
    order by a.Salary desc;
    SELECT distinct Salary
    from Worker a WHERE 3 >= (SELECT count(distinct Salary) 
    from Worker b 
    WHERE a.Salary >= b.Salary) order by a.Salary desc;
    SELECT DISTINCT Salary FROM Worker a 
    WHERE 5 >= (SELECT COUNT(DISTINCT Salary) 
    FROM Worker b 
    WHERE a.Salary <= b.Salary)
    ORDER BY a.Salary DESC;
    SELECT DEPARTMENT, sum(Salary) from Worker group by DEPARTMENT;
    SELECT FIRST_NAME, SALARY from Worker WHERE SALARY=(SELECT max(SALARY) from Worker);