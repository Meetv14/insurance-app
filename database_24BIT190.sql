show databases;
create database 24BIT190;
use 24BIT190;

-- Assignment 1

use 24BIT190;

create table deposit(
    actno varchar(5),
    cname varchar(18),
    bname varchar(18),
    amount decimal(8,2),
    adate date
);

create table branch(
    bname varchar(18),
    city varchar(18)
);

create table customers(
    cname varchar(19),
    city varchar(18)
);

create table borrow(
    loanno varchar(5),
    cname varchar(18),
    bname varchar(18),
    amount decimal(8,2)
);

insert into deposit values
('100','ANIL','VRCE',1000.00,'1995-03-01'),
('101','SUNIL','AJNI',5000.00,'1996-01-04'),
('102','MEHUL','KAROLBGH',3500.00,'1995-11-17'),
('104','MADHURI','CHANDI',1200.00,'1995-12-17'),
('105','PRAMOD','M.G.ROAD',3000.00,'1996-03-27'),
('106','SANDIP','ANDHERI',2000.00,'1996-03-31'),
('107','SHIVANI','VIRAR',1000.00,'1995-09-05'),
('108','KRANTI','NEHRU PLACE',5000.00,'1995-07-02'),
('109','MINU','POWAI',7000.00,'1995-08-10');
select * from deposit;

insert into branch values
('VRCE','NAGPUR'),
('AJNI','NAGPUR'),
('KAROLBGH','DELHI'),
('CHANDI','DELHI'),
('DHARAMPETH','NAGPUR'),
('M.G.ROAD','BANGALORE'),
('ANDHERI','MUMBAI'),
('VIRAR','MUMBAI'),
('NEHRU PLACE','DELHI'),
('POWAI','MUMBAI');
select * from branch;

insert into customers values
('ANIL','CALCUTTA'),
('SUNIL','DELHI'),
('MEHUL','BARODA'),
('MANDAR','PATNA'),
('MADHURI','NAGPUR'),
('PRAMOD','NAGPUR'),
('SANDIP','SURAT'),
('SHIVANI','MUMBAI'),
('KRANTI','MUMBAI'),
('NAREN','MUMBAI');
select * from customers;

insert into borrow values
('201','ANIL','VRCE',1000.00),
('206','MEHUL','AJNI',5000.00),
('311','SUNIL','DHARAMPETH',3000.00),
('321','MADHURI','ANDHERI',2000.00),
('375','PRAMOD','VIHAR',8000.00),
('481','KRANTI','NEHRU PLACE',3000.00);
select * from borrow;

desc deposit;
desc branch;
desc deposit;
desc borrow;
desc customers;

select * from deposit;
select * from borrow;
select * from customers;
select * from branch;

select actno, amount
from deposit;

select cname
from deposit
where amount > 4000;

select cname
from deposit
where adate > '1995-01-01';

select city
from branch
where bname = 'KAROLBGH';

select actno, amount
from deposit
where adate between '1995-01-01' and '1995-12-31';

select cname
from deposit
where bname = 'VRCE';

-- Assignment 3

use 24BIT190;

create table job(
    job_id varchar(15),
    job_title varchar(30),
    min_sal decimal(7,2),
    max_sal decimal(7,2)
);

create table employee(
    emp_no int(3),
    emp_name varchar(30),
    emp_sal decimal(8,2),
    emp_comm decimal(6,1),
    dept_no int(3)
);

insert into employee values
(101,'ANIL',6000.00,null,10),
(102,'SUNIL',4500.00,500,20),
(103,'AMIT',3000.00,null,10),
(104,'MINA',5000.00,600,30),
(105,'ANITA',3500.00,null,20);
insert into employee values (190,'Meet',8000.00,700,40);
select * from employee;

insert into job values
('FI_MGR','FINANCE MANAGER',5000.00,15000.00),
('CLERK','OFFICE CLERK',2000.00,6000.00),
('SA_MAN','SALES MANAGER',3000.00,12000.00),
('IT_PROG','PROGRAMMER',8000.00,14000.00);
insert into job values ('IT_PROG','Meet',9000.00,20000);
select * from job;

select * from employee;
select * from job;
select * from deposit;

select actno, amount from deposit
where adate between '2006-01-01' and '2006-07-25';

select *
from job
where min_sal > 4000;

select emp_name as Employee_Name, emp_sal
from employee
where dept_no = 20;

select emp_no, emp_name, dept_no
from employee
where dept_no in (10,20);

select *
from employee
where emp_comm is not null;

select cname || ' - ' || actno as Details
from deposit
where amount <> 8000;

select *
from job
where min_sal in (2000,4000);

select *
from employee
where emp_name like 'A_a%';

select emp_name, emp_no, emp_sal
from employee
where emp_name like 'Ani__';

select *
from employee
where emp_name like '_M%' or emp_name like '_N%';

select cname
from deposit
where bname in ('ANDHERI','DADAR','VIRAR');

select job_title
from job
where job_id like 'FI_%';

select job_title
from job
where job_id like '%_MGR'
and max_sal > 12000;

select *
from employee
where emp_comm is not null
and emp_name like '_n___';

select *
from employee
where emp_comm is null
and emp_name like '__a%';

select 'Example'
where 'A_B' like '%\\_%';

-- Assignment 4

use 24BIT190;

select sum(amount) as total_deposit from deposit;

select sum(amount) as total_loan from borrow where bname = 'KAROLBGH';

select bname, max(amount) as max_loan from borrow group by bname;

select count(*) as total_customers from customers;

select count(distinct city) as total_cities from customers;

create table supplier as select * from employee;
select * from supplier;

create table sup1 as select emp_no, emp_name from employee;
select * from sup1;

create table sup2 as select * from employee where 1=0;
desc sup2;

insert into sup2 select * from employee where emp_name like '_n___';
select * from sup2;

truncate table sup1;
select * from sup1;

delete from supplier where emp_no = 103;
select * from supplier;

alter table sup2 rename to renamed_sup2;
show tables;

drop table sup1;
show tables;

update employee set dept_no = 10 where emp_name like '_m%' limit 2;
select * from employee;

update employee set emp_name = 'Meet' where emp_no = 103 limit 3;
select * from employee;

alter table employee add phone decimal (10);
select * from employee;

alter table employee modify emp_name varchar(30);
desc employee;

select count(dept_no) as total_depts, count(distinct dept_no) as distinct_depts 
from employee where emp_sal > 1000;

select * from employee order by emp_name desc, emp_no asc;

select dept_no, emp_comm from employee order by dept_no asc, emp_comm desc;

set sql_safe_updates = 0;
update employee set emp_comm = 500 where dept_no = 20;
select * from employee where dept_no = 20;

select emp_comm, emp_sal from employee order by emp_comm is not null, emp_comm asc, emp_sal desc;

select emp_comm, emp_no from employee order by emp_comm asc, emp_no desc;

-- Assignment 5

use 24BIT190;

select curdate() as Date;

select emp_no,
       emp_sal,
       round(emp_sal * 1.15) as New_Salary 
from employee;

select emp_no,
       job,
       emp_sal,
       round(emp_sal * 1.15) as New_Salary,
       round(emp_sal * 1.15) - emp_sal as Increase
from employee;

select concat(upper(left(emp_name,1)),
              lower(substring(emp_name,2))) as Formatted_Name,
       length(emp_name) as Name_Length
from employee
where emp_name like 'J%'
   or emp_name like 'A%'
   or emp_name like 'M%'
order by emp_name;

select concat(emp_name,' earns ',emp_sal,' monthly') as Salary_Details
from employee;

select emp_name,
       hiredate,
       timestampdiff(month, hiredate, curdate()) as Months_Employed,
       dayname(hiredate) as Day_of_Week
from employee
order by field(dayname(hiredate),
'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday');

select emp_name,
       date_format(hiredate, '%D of %M %Y %r') as Formatted_Date
from employee;

select emp_name,
       emp_sal + ifnull(emp_comm,0) as Annual_Compensation
from employee;

alter table employee add job varchar(20) after emp_name;
alter table employee add hiredate date after emp_sal;

-- Assignment 6

use 24BIT190;
show tables;
select * from customers where cname = 'ANIL';

select c.cname from customers c 
join deposit d on c.cname = d.cname 
join borrow b on c.cname = b.cname 
where c.city = 'NAGPUR';

select distinct c.city from customers c 
join deposit d on c.cname = d.cname 
join branch b on d.bname = b.bname 
where c.city = b.city;

-- 1. Create the missing department table
create table department (
    dept_no int(3),
    dept_name varchar(20),
    location varchar(15)
);

-- 2. Insert the data based on your Assignment 6 details
insert into department (dept_no, dept_name, location) values
(10, 'ACCOUNT', 'NEW YORK'),
(15, 'FINANCE', 'MUMBAI'),
(20, 'SOFTWARE', 'AMSTERDAM'),
(25, 'COMPUTER', 'PARIS'),
(30, 'AI', 'SAN FRANSICO');

-- 3. Now run your query again!
select e.emp_name, e.dept_no, d.dept_name 
from employee e 
join department d on e.dept_no = d.dept_no;

select e.emp_name, e.emp_sal, j.job_title from employee e 
join job j on e.job = j.job_id 
where e.dept_no = 30;

select e.emp_name, d.dept_name, d.location from employee e 
join department d on e.dept_no = d.dept_no;

select e.emp_name, d.dept_name, d.location from employee e 
join department d on e.dept_no = d.dept_no 
where d.location = 'NEW YORK';

select e.emp_name as Employee, 
       e.emp_no as `Emp#`, 
       m.emp_name as Manager, 
       m.emp_no as `Mgr#` 
from employee e 
left join employee m on e.mgr = m.emp_no;

select emp_name, hiredate from employee 
where hiredate > (select hiredate from employee where emp_name = 'SCOTT');

-- Assignment 7

use 24BIT190;

select sum(amount) as total_deposit
from deposit
where adate > '1996-01-01';

select sum(d.amount) as total_deposit
from deposit d
join customers c on d.cname = c.cname
where c.city = 'NAGPUR';

select max(d.amount) as max_deposit
from deposit d
join customers c on d.cname = c.cname
where c.city = 'MUMBAI';

select 
max(emp_sal) as maximum,
min(emp_sal) as minimum,
sum(emp_sal) as sum,
round(avg(emp_sal)) as average
from employee;

select 
(max(emp_sal) - min(emp_sal)) as difference
from employee;

select count(*) as total_employees
from employee;

select avg(emp_sal) as avg_salary
from employee
group by dept_no;

select job, dept_no, sum(emp_sal) as total_salary
from employee
group by job, dept_no;

select avg(emp_sal) as avg_salary
from employee
group by dept_no
having avg(emp_sal) > 2000;

select job, sum(emp_sal) as total_salary
from employee
where job <> 'PRESIDENT'
group by job
having sum(emp_sal) > 3000
order by total_salary;

select b.bname, sum(d.amount) as total_deposit
from deposit d
join branch b on d.bname = b.bname
where b.city = 'MUMBAI'
group by b.bname
having sum(d.amount) > 5000;

-- Assignment 8

use 24BIT190;

set sql_safe_updates = 0;

update deposit
set amount = amount * 1.10;
select * from deposit;

update deposit
set amount = amount * 1.10
where bname = 'VRCE';

select * from deposit where bname = 'VRCE';

update deposit
set amount = amount * 1.10
where cname in
(select cname from customers where city = 'NAGPUR')
and bname in
(select bname from branch where city = 'MUMBAI');

insert into deposit
values ('110','PRAMOD','ANDHERI',4000,'1996-01-01');

select d.cname, d.bname, d.amount, c.city, b.city
from deposit d
join customers c on d.cname = c.cname
join branch b on d.bname = b.bname
where c.city = 'NAGPUR'
and b.city = 'MUMBAI';

update employee
set dept_no = ( select dept_no
from (select dept_no from employee where emp_no = 7788) as t )
where job = ( select job
from (select job from employee where emp_no = 7844) as t2 );

select emp_no, emp_name, job, dept_no
from employee;

start transaction;

update deposit
set amount = amount - 10
where cname = 'ANIL'
and bname in (
    select bname from (select bname from deposit where cname = 'SUNIL') as t
);

select cname, bname, amount
from deposit
where cname in ('ANIL','SUNIL');

-- update deposit
-- set amount = amount + 10
-- where cname = 'SUNIL'
-- and bname in (
--    select bname from (select bname from deposit where cname = 'ANIL') as t
-- );

commit;

update deposit set amount = amount + 100
where (bname, amount) in
(select bname, max_amt from (select bname, max(amount) as max_amt from deposit
group by bname ) as temp
);

select bname, cname, amount
from deposit
where (bname, amount) in (
select bname, max(amount)
from deposit
group by bname );

delete from deposit where bname in
(select bname from ( select bname from deposit group by bname
having count(cname) between 1 and 3 ) as temp
);

select * from deposit;

delete from deposit
where cname = 'VIJAY';

select * 
from deposit
where cname = 'VIJAY';

delete from borrow
where bname in (select bname from ( select bname from borrow
group by bname having avg(amount) < 1000 ) as temp
);

select * from borrow;

-- Assignment 9

use 24BIT190;

-- insert into employee (emp_no, emp_name, emp_sal, emp_comm, dept_no) values (111,'SCOTT',7000,null,30), (112,'FORD',9000,null,20);

-- 1
select emp_name, hiredate
from employee
where dept_no = (select dept_no from employee where emp_name = 'SCOTT')
and emp_name <> 'SCOTT';

select cname,bname from deposit where cname='SUNIL';

insert into deposit
values ('130','SUNIL','AJNI',5000,'1996-02-10');

-- 2
select cname from deposit where bname in 
(select bname from branch where city in
(select city from branch where bname in
(select bname from deposit
where cname = 'SUNIL')));

insert into deposit values ('140','PRAMOD','VRCE',4500,'1996-05-10');
insert into borrow values ('601','PRAMOD','VRCE',3000);

-- 3
select d.*, b.* from deposit d
left join borrow b on d.cname = b.cname
where d.cname in (select cname
from customers where city =
(select city from customers
where cname = 'PRAMOD'));

-- 4
select emp_no, emp_name
from employee
where emp_sal > (select avg(emp_sal) from employee)
order by emp_sal;
--

select cname, city 
from customers 
where cname='ANIL';

select d.cname, d.amount, c.city
from deposit d
join customers c on d.cname = c.cname;

insert into deposit
values ('150','ANIL','VRCE',3000,'1996-06-01');

-- 5
select cname from deposit
where amount > 2000 and cname in (
select cname from customers
where city = ( select city from customers where cname='ANIL' ) );

update employee
set mgr = 112
where emp_name in ('ANIL','SUNIL','AMIT');

-- 6
select emp_name, emp_sal
from employee where mgr =
(select emp_no from employee
where emp_name = 'FORD');

-- 7
select dept_no, emp_name, job
from employee where dept_no =
(select dept_no from department
where dept_name = 'ACCOUNT');

insert into deposit values ('142','AMIT','VRCE',5000,'1996-05-12');
insert into deposit values ('143','MEHUL','VRCE',6000,'1996-05-13');

-- 8
select bname from deposit
group by bname having count(cname) =
(select max(cnt) from
(select count(cname) as cnt
from deposit
group by bname) as temp);

-- 9
select city from branch
group by city having count(bname) =
(select max(cnt) from
(select count(bname) as cnt
from branch
group by city) as temp);

insert into customers values ('KIRAN','MUMBAI');
insert into deposit values ('144','KIRAN','ANDHERI',3000,'1996-05-14');

insert into customers values ('ROHAN','MUMBAI');
insert into deposit values ('145','ROHAN','ANDHERI',3200,'1996-05-15');

-- 10
select cname from customers
where city in (select city
from (select c.city, count(d.cname) as total
from customers c join deposit d
on c.cname = d.cname
group by c.city
order by total desc
limit 1) as temp);

-- Assignment 10