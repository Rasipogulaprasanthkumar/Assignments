create database revature;
use revature;
create table emp (
  id int auto_increment primary key,
  emp_name varchar(30),gender varchar(10),department varchar(20), designation varchar(30),
  salary int, location varchar(30),joining_date date,email varchar(50)
);
select * from emp;

drop table emp;

insert into emp
(emp_name, gender, department, designation, salary, location, joining_date, email)
values
('Arun', 'Male', 'IT', 'Developer', 45000, 'Chennai', '2022-01-10', 'arun@company.com'),
('Divya', 'Female', 'HR', 'HR Executive', 40000, 'Bangalore', '2021-05-15', 'divya@company.com'),
('Mubeen', 'Male', 'IT', 'Senior Developer', 55000, 'Chennai', '2023-03-20', 'mubeen@company.com'),
('Ravi', 'Male', 'Finance', 'Accountant', NULL, 'Mumbai', '2020-07-18', 'ravi@company.com'),
('Anita', 'Female', 'Sales', 'Sales Executive', 38000, 'Delhi', '2022-09-12', 'anita@company.com'),
('Kumar', 'Male', 'HR', 'Recruiter', 32000, 'Chennai', '2021-11-05', 'kumar@company.com'),
('Divya', 'Female', 'IT', 'Tester', 40000, 'Bangalore', '2022-06-25', 'divya.it@company.com'),
('Rahul', 'Male', 'IT', 'Developer', 45000, 'Chennai', '2020-03-14', NULL),
('Sneha', 'Female', 'Finance', 'Analyst', NULL, 'Mumbai', '2023-01-08', 'sneha@company.com'),
('Amit', 'Male', 'Sales', 'Sales Manager', 60000, 'Delhi', '2019-12-01', 'amit@company.com'),
('Pooja', 'Female', 'HR', 'HR Executive', 40000, 'Chennai', '2021-04-19', NULL),
('Ramesh', 'Male', 'IT', 'Support Engineer', 30000, 'Hyderabad', '2022-08-10', 'ramesh@company.com'),
('Suresh', 'Male', 'IT', 'Developer', 45000, 'Chennai', '2020-10-30', 'suresh@company.com'),
('Neha', 'Female', 'Sales', 'Sales Executive', 38000, 'Delhi', '2023-02-14', 'neha@company.com'),
('Arun', 'Male', 'IT', 'Developer', 45000, 'Chennai', '2021-09-09', 'arun.it@company.com'),
('Kiran', 'Male', 'Finance', 'Accountant', NULL, 'Mumbai', '2022-12-21', 'kiran@company.com'),
('Meena', 'Female', 'HR', 'Recruiter', 32000, 'Bangalore', '2020-06-11', 'meena@company.com'),
('Vijay', 'Male', 'IT', 'Tester', 35000, 'Hyderabad', '2023-04-01', NULL),
('Anita', 'Female', 'Sales', 'Sales Executive', 38000, 'Delhi', '2021-07-07', 'anita.sales@company.com'),
('Rohit', 'Male', 'IT', 'Developer', 45000, 'Chennai', '2022-11-18', 'rohit@company.com'),
('Sanjay', 'Male', 'IT', 'Developer', NULL, 'Chennai', '2020-02-02', NULL);


-- Display all employee records.
select * from emp;
-- Display only employee ID, name, and department.
select id,emp_name,department from emp;
-- Display employee name and salary for all employees.
select emp_name,salary from emp;
-- Display employees whose salary is greater than 40,000.
select * from emp where salary>40000;
-- Display employees whose salary is less than or equal to 35,000.
select * from emp where salary<=40000;
-- Display employees whose salary is exactly 45,000.
select * from emp where salary=40000;
-- Display employees who joined after 01-Jan-2022.
select * from emp where joining_date > '2022-01-01';
-- Display employees who joined before 01-Jan-2021.
select * from emp where joining_date < '2021-01-01';
-- Display employees whose salary is between 35,000 and 50,000.
select*from emp where salary between 35000 and 50000;
-- Display employees whose salary is not between 30,000 and 45,000.
select*from emp where salary not between 35000 and 50000;
-- Display employees whose joining date is between 01-Jan-2021 and 31-Dec-2022.
select*from emp where joining_date between '2021-01-01' and '2022-12-31';
-- Display employees working in IT or HR departments.
select * from emp where department in('IT','HR');
-- Display employees working in Chennai, Bangalore, or Hyderabad.
select * from emp where location in('Chennai','Bangalore','Hyderabad');
-- Display employees whose salary is IN (32000, 38000, 40000).
select * from emp where salary in(32000, 38000, 40000);
-- Display employees not working in Mumbai.
select * from emp where location not in('Mumbai');
-- Display employees whose department is not in IT and HR.
select * from emp where department not in('IT','HR');
-- Display employees whose designation is not in Developer and Tester.
select * from emp where designation not in('Developer','Tester');
-- Display employees whose name starts with ‘A’.
select * from emp where emp_name like 'A%';
-- Display employees whose salary is NULL.
select * from emp where salary is null;
-- Display employees whose email is NULL.
select * from emp where email is null;
-- Display employees whose salary is NOT NULL.
select * from emp where salary is not null;
-- Display employees whose email is NOT NULL.
select * from emp where email is not null;
-- Display employees whose name ends with ‘i’.
select * from emp where emp_name like '%i';
-- Display employees whose name contains ‘vi’.
select * from emp where emp_name like '%v%i%';
-- Display employees whose email contains ‘@company.com’.
select * from emp where email like '%@company.com%';
-- Display employees whose designation ends with ‘Engineer’.
select * from emp where designation like '%Engineer';
-- Display all employees ordered by salary ascending.
select * from emp order by salary asc;
-- Display employees ordered by department ASC and salary DESC.
select * from emp order by department,salary desc;
-- Display employees ordered by location ASC and employee name ASC.
select * from emp order by location asc, emp_name asc;
-- Display employees working in IT department AND salary > 45,000.
select * from emp where department = 'IT' and salary > 45000;
-- Display employees working in HR OR Sales department.
select * from emp where department ='HR' or 'Sales department';
-- Update salary to 50,000 for employees whose salary is NULL.
select * from emp;
update emp set salary = 50000 where salary is null;
-- Increase salary by 5,000 for all IT employees.
update emp set salary = salary+5000 where salary>100;
-- Display employees having the same name more than once.
select emp_name, count(emp_name)from emp group by emp_name having count(emp_name)>1; 
-- Display employees having the same salary.
select salary ,count(salary) from emp group by salary having count(salary)>1;
-- Display employees working in the same department and same location.
select * from emp  where (department,location) in(select department,location from emp group by department,location having count(*)>1) order by department,location,emp_name;
-- Update location to Hyderabad for employees working in HR.
update emp set location ='Hyderabad' where department='HR';
select*from emp;

-- Display employees NOT working in IT department.
select * from emp where department not in('IT');
-- Display employees working in IT AND located in Chennai.
select * from emp where department in ('IT') and location in ('chennai');
-- Display employees ordered by salary DESC and joining date ASC.

-- Display all employees ordered by salary descending.
select * from emp order by salary desc;
-- Display all employees ordered by joining date ascending.
select * from emp order by joining_date asc;
-- Display all employees ordered by employee name alphabetically.
select * from emp order by emp_name asc;



