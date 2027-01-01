create database STUDENT;

CREATE TABLE STUDENT.PERSON
( 
 PERSONID int,
 FIRSTNAME varchar(255),
 ADDRESS VARCHAR (255)
 )
 alter table student.person
 add column salary int;
 
 INSERT INTO STUDENT.PERSON(PERSONID,FIRSTNAME,ADDRESS,salary) VALUES(1,'ASHAR','XYZ',100000);
 INSERT INTO STUDENT.PERSON(PERSONID,FIRSTNAME,ADDRESS,salary) VALUES(2,'SARA','ABC',20000);
 INSERT INTO STUDENT.PERSON(PERSONID,FIRSTNAME,ADDRESS,salary) VALUES(3,'ZARA','ZRC',30000);
 SELECT * FROM STUDENT.PERSON;
 SET SQL_SAFE_UPDATES = 0;
 DELETE FROM STUDENT.PERSON WHERE salary IS NULL;
 SET SQL_SAFE_UPDATES = 1;

 select *
 from student.person;
 SELECT FIRSTNAME
 FROM STUDENT.PERSON;
 select *
 from student.person
 where firstname='sara';
 select *
 from student.person
 where not address='abc';
 SELECT *
 FROM STUDENT.PERSON
 ORDER BY FIRSTNAME;
 
 use sql_inventory;
 select *
 from products
 select product_id
 from products
 where quantity_in_stock in (70,90);
 SELECT * FROM sql_hr.employees;
 use sql_hr;
 select first_name,last_name
 from employees
 where salary between 50000 and 100000
 select *
 from employees
 where last_name like '%e%'
 select *
 from employees
 where job_title regexp 'c[ot]'
 use sql_invoicing;
 select *
 from invoices
 select *
 from invoices
 where payment_date is null
  select *
 from invoices
 where payment_date is not null
 use sql_hr;
 select *
 from employees
 order by first_name
 select *
 from employees
 limit 3
 use sql_store;
 select order_id, first_name, last_name,o.customer_id
 from orders o
 join customers c
          on o.customer_id= c.customer_id
select oi.quantity, p.quantity_in_stock
from order_items oi
join sql_inventory.products p
               on oi.product_id= p.product_id
use sql_hr;
select e.employee_id, e.first_name,m.first_name as manager
from employees e
join employees m
         on e.reports_to= m.employee_id;
use sql_store;
select oi.order_id, oin.order_id
from order_items oi
join order_item_notes oin
              on oi.order_id = oin.order_id
              and oi.product_id = oin.product_id
select c.customer_id, c.first_name, o.customer_id
from customers c
left join orders o
			on c.customer_id = o.customer_id
left join shippers sh
          using (shipper_id)
select c.first_name, p.name
from customers c
cross join products p
order by c.first_name  
select customer_id, first_name,points,'bronze' as type
from customers
where points<2000
union
select customer_id, first_name,points,'silver' as type
from customers
where points between 2000 and 3000
union
select customer_id, first_name,points,'gold' as type
from customers
where points>3000
insert into customers (
first_name,
last_name,
 birth_date,
 address,
 state,
 city)
values (
'ashar',
'rehman',
'1990-01-01',
'ad',
'ci',
'da')












insert into shippers (name)
 values 
 ('ashar'),
 ('ahmar'),
 ('faizan');

           
         
              
 
 
 

 
 