-- Assignment-02 Constraints --
-- Create following tables and applyappropriate constraint for the same and add 5 records in tables.
-- 1)Employees(empid(Primary key),name (not null),phone, city,email(unique,not null)

create database Employeeinfo;
use Employeeinfo;
create table employees(
empid int Primary key,
name varchar(50),
phone varchar(10),
city varchar(50),
email varchar(100) UNIQUE NOT NULL);
-- insert 5 records --
INSERT INTO Employees VALUES
(101,'Rahul','9876543210','Pune','rahul@gmail.com');
INSERT INTO Employees VALUES
(102,'Priya','9876543211','Mumbai','priya@gmail.com');
INSERT INTO Employees VALUES
(103,'Amit','9876543212','Nagpur','amit@gmail.com');
INSERT INTO Employees VALUES
(104,'Sneha','9876543213','Nashik','sneha@gmail.com');
INSERT INTO Employees VALUES
(105,'Rohan','9876543214','Aurangabad','rohan@gmail.com')




-- Q2 )Products(order_id(primary key),order_date(notnull),amount(>0),qty(>0),cid(foreign key),status(Pending or Completed)

CREATE TABLE Products(
 order_id INT PRIMARY KEY,
 order_date DATE NOT NULL,
 amount DECIMAL(10,2) CHECK(amount>0),
 qty INT CHECK(qty>0),
 cid INT,
 status VARCHAR(20) CHECK(status IN ('Pending','Completed')),
 FOREIGN KEY(cid) REFERENCES Colleges(clg_id)
);

INSERT INTO Products VALUES
(1,'2026-08-01',2500,2,1,'Pending'),
(2,'2026-08-02',3500,3,2,'Completed'),
(3,'2026-08-03',1200,1,3,'Pending'),
(4,'2026-08-04',4500,4,4,'Completed'),
(5,'2026-08-05',1800,2,5,'Pending');
SELECT * FROM Products;




-- Q3 Colleges(clg_id(Primary key),name(not null),email(not null,unique),city,contact (unique)

CREATE TABLE Colleges(
 clg_id INT PRIMARY KEY,
 name VARCHAR(50) NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 city VARCHAR(50),
 contact VARCHAR(15) UNIQUE
);
INSERT INTO Colleges VALUES
(1,'MIT','mit@gmail.com','Pune','9876500001'),
(2,'COEP','coep@gmail.com','Pune','9876500002'),
(3,'SGBAU','sgbau@gmail.com','Amravati','9876500003'),
(4,'Government College','gov@gmail.com','Nagpur','9876500004'),
(5,'Modern College','modern@gmail.com','Mumbai','9876500005');
SELECT * FROM Colleges;




-- Q4 Student(sid(primary key),sname(not null),email(unique,notnull),contact,city,clg_id(foreign key)

CREATE TABLE Student(
 sid INT PRIMARY KEY,
 sname VARCHAR(50) NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 contact VARCHAR(15),
 city VARCHAR(50),
 clg_id INT,
 FOREIGN KEY(clg_id) REFERENCES Colleges(clg_id)
);

INSERT INTO Student VALUES
(101,'Rahul','rahuls@gmail.com','9876543210','Pune',1),
(102,'Priya','priyas@gmail.com','9876543211','Mumbai',2),
(103,'Amit','amits@gmail.com','9876543212','Amravati',3),
(104,'Sneha','snehas@gmail.com','9876543213','Nagpur',4),
(105,'Rohan','rohans@gmail.com','9876543214','Nashik',5);
SELECT * FROM Student;




-- 5)Result(rid(primarykey),rdate(not null),grade(A,B,C,F),per(>0 and <100),sid(foreignkey),semester

CREATE TABLE Result(
 rid INT PRIMARY KEY,
 rdate DATE NOT NULL,
 grade CHAR(1) CHECK(grade IN ('A','B','C','F')),
 per DECIMAL(5,2) CHECK(per>0 AND per<100),
 sid INT,
 semester INT,
 FOREIGN KEY(sid) REFERENCES Student(sid)
);

INSERT INTO Result VALUES
(1,'2026-08-01','A',89.50,101,1),
(2,'2026-08-01','B',75.20,102,1),
(3,'2026-08-01','C',65.40,103,2),
(4,'2026-08-01','A',91.00,104,2),
(5,'2026-08-01','F',35.00,105,1);
SELECT * FROM Result;