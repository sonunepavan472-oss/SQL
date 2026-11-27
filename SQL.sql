-- SQL 02 JULY --
-- Create database/schema --
create database java_full_stack_sql;

-- to see all the schemas we use show databases --
show databases;

-- to use the schema/DB --
use java_full_stack_sql;

-- create table students --
create table student(id int,name varchar(30),mks float); 

-- desc or describe is used to show the table structure --
desc student;