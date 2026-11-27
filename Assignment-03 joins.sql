-- Assignment-03 on Joins --

-- consder the following tablespresenting a libary system --

create database library;
use library;

create table author (author_id int primary key,first_name varchar(30),last_name varchar(30));

create table book (book_id int primary key,title varchar(100),author_id int,genre varchar(30),
foreign key (author_id) references author(author_id));

create table members (member_id int primary key,first_name varchar(30),
last_name varchar(30),membership_type varchar(20));

create table loan (loan_id int primary key,book_id int,member_id int,loan_date date,
return_date date,foreign key (book_id) references book(book_id),foreign key (member_id) 
references members(member_id));

insert into author values(1,'Aeron ','vale'),(2,'Nyra','Solen'),(3,'Kael','Arden'),
(4,'Elian','Crest'),(5,'Zevin ','Ashford');
select * from author;
insert into book values(101,'harry potter',1,'fantasy'),(102,'1984',2,'dystopian'),
(103,'five point someone',3,'fiction'),(104,'the blue umbrella',4,'children'),
(105,'malgudi days',5,'classic'),(106,'harry potter 2',1,'fantasy');
select * from book;
insert into members values(201,'mayur','ghuga','gold'),(202,'om','patil','silver'),
(203,'pavan','sonune','gold'),(204,'dhnashri','dhumane','silver'),(205,'ram','avchar','gold');
select * from members;
insert into loan values(301,101,201,'2025-01-10','2025-01-20'),(302,102,202,'2025-02-05',null),
(303,103,203,'2025-02-15','2025-02-25'),(304,104,204,'2025-03-01',null),(305,105,205,'2025-03-10','2025-03-18');
select * from loan;

-- Q1)Retrieve a list of book titles,authors’ names, and genres for books that have been loaned out --

select title,first_name ,genre
from book b inner join author a
on b.author_id = a.author_id
inner join loan l
on b.book_id = l.book_id;

-- q2)  Retrieve all books and their authors, but only show books that have been loaned to members--

select title,a.first_name
from book b inner join author a
on b.author_id = a.author_id
inner join loan l
on b.book_id = l.book_id
inner join members m
on l.member_id = m.member_id;

-- q3)List members and the books they have borrowed, only including those who have actually borrowed books. --

select first_name,title
from members m inner join loan l
on m.member_id = l.member_id
inner join book b
on l.book_id = b.book_id;

-- q4) List the titles of books and the authors of books that have been returned (have a return_date)--

select title,first_name
from book b inner join author a
on b.author_id = a.author_id
inner join loan l
on b.book_id = l.book_id
where l.return_date is not null;

-- q5) List the authors and books that are being currently borrowed (books with no return_date)-- 

select a.first_name,title
from author a inner join book b
on a.author_id = b.author_id
inner join loan l
on b.book_id = l.book_id
where l.return_date is null;


-- Assignment-02 joins --

create table department (department_id int primary key,department_name varchar(50));

create table employee (employee_id int primary key,employee_name varchar(50),department_id int,
    salary decimal(10,2),hire_date date,foreign key (department_id) references department(department_id));
  
insert into department values(1, 'it'),(2, 'sales'),(3, 'hr'),(4, 'finance');

insert into employee values(101, 'pavan', 1, 60000, '2022-05-15'),(102, 'mayur', 2, 45000, '2023-02-10'),
(103, 'amit', 1, 75000, '2021-11-20'),(104, 'sumit', 3, 50000, '2023-01-05'),
(105, 'yadav', 2, 55000, '2024-03-18'),(106, 'om', 4, 65000, '2022-09-25'),
(107, 'dhnashri', 1, 80000, '2023-06-12'),(108, 'pooja', 3, 48000, '2024-01-08'),
(109, 'vikas', 4, 70000, '2021-04-30'),(110, 'anjali', 2, 62000, '2022-12-15');

-- Q1:Write an SQL query to retrieve a list of employee names along with their department names.
  
select employee_name, department_name
from employee inner join department
on employee.department_id = department.department_id;

-- Q2:Write an SQL query to find the names of employees who have been working in IT departments.
select employee_name
from employee e inner join department d
on e.department_id = d.department_id
where d.department_name = 'it';

-- Q3:Write an SQL query to find the names of employees who work in the Sales department and were hired after January 1, 2023.

select employee_name
from employee e inner join department d
on e.department_id = d.department_id
where d.department_name = 'sales'
and e.hire_date > '2023-01-01';

-- Q4:Write an SQL query to count how many employees work in each department. Return the department name and the number of employees in that department.

select department_name,count(employee_id) as total_employees
from department d inner join employee e
on d.department_id = e.department_id
group by d.department_name;



-- Assignment-03 joins --
--  solve the queries from for the same  --

-- Q1:Retrieve a list of all members with the books they have borrowed, showing members who haven't borrowed anybooks.
select first_name,title
from members m left join loan l
on m.member_id = l.member_id
left join book b
on l.book_id = b.book_id;

-- Q2:Retrieve a list of all books with their authors and genres, showing all books whether they are borrowed or not.

select title,first_name,genre
from loan l right join book b
on l.book_id = b.book_id
inner join author a
on b.author_id = a.author_id;

-- Q3:List members and their books,showing members who have not borrowed any books.

select first_name,title
from members m left join loan l
on m.member_id = l.member_id
left join book b
on l.book_id = b.book_id;

-- Q4:Retrieve a list of all books and their members, showing all books even those that are not currently borrowed.

select title,first_name
from loan l right join book b
on l.book_id = b.book_id
left join members m
on l.member_id = m.member_id;

-- 5:List books by the same author
SELECT  a.first_name,b1.title AS Book1,
    b2.title AS Book2
FROM Book b1 INNER JOIN Book b2
    ON b1.author_id = b2.author_id
INNER JOIN Author a
    ON b1.author_id = a.author_id
WHERE b1.book_id < b2.book_id;

-- Q6:Listall books and their members, even if no one has borrowed a book.
select title,first_name
from loan l right join book b
on l.book_id = b.book_id
left join members m
on l.member_id = m.member_id;

