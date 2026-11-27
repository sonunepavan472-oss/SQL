-- Assignment no-1 --
-- Q1- Student Management System
create database Student_Management_System;
use Student_Management_System;
-- create table student
create table student(rollno int,first_name varchar(50),last_name varchar(50),birthdate date);
-- insert 10 records
insert into student values(1,'atharva','pawar','2004-06-11');
insert into student values(2,'shardul','gole','2003-09-20');
insert into student values(3,'pratik','shinde','2002-08-27');
insert into student values(4,'salman','patel','2006-03-24');
insert into student values(5,'shraddha','mane','2001-04-15');
insert into student values(6,'karan','shinde','2000-02-16');
insert into student values(7,'akshay','pawar','2007-07-22');
insert into student values(8,'vijay','bhosale','2003-04-10');
insert into student values(9,'muskan','patel','2006-02-02');
insert into student values(10,'shivam','pawar','2005-01-01');
-- add 3 duplicate records into table
insert into student values(1,'atharva','pawar','2004-06-11');
insert into student values(2,'shardul','gole','2003-09-20');
insert into student values(3,'pratik','shinde','2002-08-27');
-- display first_name and last_name from student
select first_name, last_name from student;
-- display all records from student
select * from student;
-- add new column parcentage
alter table student add percentage decimal(5,2);
-- rename birthdate column to dob
alter table student rename column birthdate to dob;
-- update all records add value in column percentage
update student set percentage = 75.00 where rollno=1;
update student set percentage = 80.00 where rollno=2;
update student set percentage = 65.00 where rollno=3;
update student set percentage = 50.00 where rollno=4;
update student set percentage = 66.00 where rollno=5;
update student set percentage = 55.00 where rollno=6;
update student set percentage = 36.00 where rollno=7;
update student set percentage = 40.00 where rollno=8;
update student set percentage = 95.00 where rollno=9;
update student set percentage = 88.00 where rollno=10;
-- remove percentage column from table
alter table student drop column percentage;
-- delete specific records where rollno=104
delete from student where rollno=104;
-- rename table student to studentinfo
rename table student to studentinfo;
-- truncate table (remove all records)
truncate table studentinfo;
-- drop table (delete table permanently)
drop table studentinfo;

-- Q2 Employee Management --

create database Employee_Management;
use Employee_Management;
Create table Employee(EmployeeID int,EmployeeName varchar(50),
Department varchar(50),Salary decimal(10,2),JoiningDate Date);
 
 -- Insert 12 employee records.
INSERT INTO Employee VALUES (101,'Rahul','HR',25000,'2022-01-10');
INSERT INTO Employee VALUES (102,'Priya','IT',35000,'2021-05-15');
INSERT INTO Employee VALUES (103,'Amit','Sales',30000,'2023-02-20');
INSERT INTO Employee VALUES (104,'Sneha','Finance',40000,'2020-08-12');
INSERT INTO Employee VALUES (105,'Rohan','IT',32000,'2022-06-18');
INSERT INTO Employee VALUES (106,'Pooja','HR',28000,'2021-11-25');
INSERT INTO Employee VALUES (107,'Karan','Sales',33000,'2023-01-05');
INSERT INTO Employee VALUES (108,'Neha','Finance',45000,'2019-09-30');
INSERT INTO Employee VALUES (109,'Vikas','IT',37000,'2020-12-10');
INSERT INTO Employee VALUES (110,'Anjali','HR',29000,'2022-04-14');
INSERT INTO Employee VALUES (111,'Sagar','Sales',31000,'2021-07-22');
INSERT INTO Employee VALUES (112,'Meena','Finance',42000,'2023-03-08');

-- Display all employees --
SELECT * FROM Employee;

-- Display only EmployeeName and Salary --
select EmployeeName,Salary FROM EMPLOYEE;

-- Add a new column Bonus.
alter table EMPLOYEE add BONUS decimal(10,2);

-- Update Bonus for all employees by ₹500.
update employee SET Bonus=500;

-- Delete the employee whose EmployeeID = 105.
Delete from employee WHERE EmployeeID = 105;

-- Rename Salary to BasicSalary.
ALTER TABLE employee RENAME COLUMN salary to BasicSalary;

-- Drop the Bonus column.
ALTER TABLE employee DROP COLUMN Bonus;

-- Rename the table to EmployeeDetails.
RENAME TABLE employee To EmployeeDetails;

-- Q3 EmployeeDetails --
 
 create database EmployeeDetails;
USE EmployeeDetails;
CREATE TABLE product(
ProductID int,
ProductName varchar(50),
Category varchar(50),
Price int,
Quantity int);

-- Insert 10 records.
INSERT INTO Product VALUES (101,'Laptop','Electronics',50000,10);
INSERT INTO Product VALUES (102,'Mouse','Electronics',700,50);
INSERT INTO Product VALUES (103,'Keyboard','Electronics',1200,30);
INSERT INTO Product VALUES (104,'Chair','Furniture',2500,15);
INSERT INTO Product VALUES (105,'Table','Furniture',5000,8);
INSERT INTO Product VALUES (106,'Bag','Accessories',1500,20);
INSERT INTO Product VALUES (107,'Bottle','Kitchen',300,40);
INSERT INTO Product VALUES (108,'Fan','Electronics',2200,12);
INSERT INTO Product VALUES (109,'Notebook','Stationery',100,100);
INSERT INTO Product VALUES (110,'Printer','Electronics',8500,5);

-- Display all products.
select * from product;

-- Display products with Price greater than ₹1000.
select * from product where price>1000; 

-- Add a column Discount
ALTER TABLE product ADD Discount int;

-- Update Discount for all products.
UPDATE product set discount=500;

-- Delete the product with ProductID = 103.
Delete from product where productid=103;

-- Truncate the table.
Truncate table product;

-- Drop the table.
drop table product;

