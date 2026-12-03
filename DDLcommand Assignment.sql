-- Assignment1--
-- DDL--
create database employee;
use employee;
create table Departments(department_id int primary key,
department_name varchar(100));
create table Location(location_id int primary key,
location varchar(30));
create table Employees(
employee_id int primary key,
employee_name varchar(50),
gender enum('M','F'),
age int,
hire_date date,
designation varchar(100),
department_id int,foreign key(department_id) references Departments(department_id),
location_id int,foreign key(location_id) references Location(location_id),
salary decimal(10,2));

-- alter--
alter table Employees add column email varchar(50);
alter table Employees modify designation varchar(500);
alter table Employees drop column age;
alter table Employees rename column  hire_date to date_of_joining;
-- rename--
rename table Departments to Departments_Info;
rename table Location to Locations;
truncate table employees;
drop table employees;
drop database employee;

-- Constrains--
create database employee;
use employee;
create table Departments(department_id int primary key auto_increment,
department_name varchar(100) unique not null);

create table Location(location_id int primary key auto_increment,
location varchar(30) unique not null);

create table Employees(
employee_id int primary key auto_increment,
employee_name varchar(50) not null,
gender enum('M','F') not null,
age int check(age>=18),
hire_date date default(current_date),
designation varchar(100),
department_id int,foreign key(department_id) references Departments(department_id),
location_id int,foreign key(location_id) references Location(location_id),
salary decimal(10,2)
);


