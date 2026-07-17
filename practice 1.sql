create database studio

use studio


create table practice(Employee_ID int primary key identity(1,1)  not null,
Name varchar(100) not null,
Gender varchar (188) not null,	
Department varchar(100) not null,
Job_Title varchar(100) not null,	
Date_of_Joining	int not null,
Salary bigint not null,	
Email varchar(100) not null,	
Phone bigint not null,
Status varchar(100) not null);

select *from practice
drop table practice

insert into practice(Name,Gender,Department,Job_Title,Date_of_Joining,Salary, Email,Phone,Status )
values('Aarav Sharma',	'Male',	'Engineering',	'Software Engineer',	2021-03-15,	 85000, 'aarav.sharma@company.com',	+91-9876543210,'Active'),
('Priya Reddy',	'Female',	'Marketing',	'Marketing Manager',	2019-07-01,	92000,	'priya.reddy@company.com',	+91-9876543211,'Active'),
('Rohan Mehta',	'Male',	'Finance',	'Financial Analyst'	,2020-11-20,	78000,	'rohan.mehta@company.com',	+91-9876543212,	'Active'),
('Kiran Patel','Male',	'Engineering',	'DevOps Engineer',	2020-06-05,	90000,	'kiran.patel@company.com',	+91-9876543214,	'Active'),
('Divya Nair',	'Female',	'Sales',	'Sales Executive',	2021-09-22,	60000,	'divya.nair@company.com',	+91-9876543215,	'Active'),
('Vikram Singh',	'Male',	'Operations',	'Operations Manager',	2018-04-17,	105000,	'vikram.singh@company.com',	+91-9876543216,	'Active'),
('Anjali Gupta'	,'Female',	'Engineering',	'Data Scientist',	2022-08-30,	95000,	'anjali.gupta@company.com',	+91-9876543217,	'Active'),
('Suresh Kumar'	,'Male',	'Finance',	'Accountant	',2019-12-01,	70000,	'suresh.kumar@company.com',	+91-9876543218,	'On Leave'),
('Meena Bose'	,'Female',	'Marketing',	'Content Strategist',	2023-02-14,	68000,	'meena.bose@company.com',	+91-9876543219,	'Active'),
('Arjun Pillai'	,'Male',	'Engineering',	'Frontend Developer',	2021-05-11,	82000,	'arjun.pillai@company.com',	+91-9876543229,'Active'),
('Pooja Verma'	,'Female',	'Human Resources',	'Recruitment Lead',	2020-03-25,	74000,	'pooja.verma@company.com',	+91-9876543221,	'Active'),
('Nikhil Joshi'	,'Male',	'Sales',	'Sales Manager',	2017-10-08,	110000,	'nikhiljoshi@company.com',	+91-9876543222,	'Active'),
('Kavya Rao	','Female',	'Operations	','Logistics Coordinator',	2022-11-19,	58000,	'kavya.rao@company.com',	+91-9876543223,	'Active'),
('Rahul Desai',	'Male',	'Engineering',	'Backend Developer	',2020-09-03,	88000,	'rahul.desai@company.com',	+91-9876543224,'Inactive');


alter table practice add performes_score float

--changing  column name and type
alter table practice
alter column  performes_score bigint

--drop column 
alter table practice drop column performes_score
select* from practice


delete FROM PRACTICE WHERE EMPLOYEE_ID=1
 
SELECT *FROM PRACTICE

---UPDATE INSERT VALUES TO NEW COLUMN

UPDATE PRACTICE SET PERFORMES_SCORE =45.44

UPDATE PRACTICE SET PERFORMES_SCORE =46.44 WHERE EMPLOYEE_ID =3

UPDATE PRACTICE SET PERFORMES_SCORE =49.99 WHERE EMPLOYEE_ID =4
UPDATE PRACTICE SET PERFORMES_SCORE =45.54 WHERE EMPLOYEE_ID =5
UPDATE PRACTICE SET PERFORMES_SCORE =42.52 WHERE EMPLOYEE_ID =6
UPDATE PRACTICE SET PERFORMES_SCORE =40.12 WHERE EMPLOYEE_ID =7

UPDATE PRACTICE SET PERFORMES_SCORE =20.13 WHERE EMPLOYEE_ID =8
UPDATE PRACTICE SET PERFORMES_SCORE =36.23 WHERE EMPLOYEE_ID =9
UPDATE PRACTICE SET PERFORMES_SCORE =41.47 WHERE EMPLOYEE_ID =10
UPDATE PRACTICE SET PERFORMES_SCORE =35.46 WHERE EMPLOYEE_ID =11

UPDATE PRACTICE SET PERFORMES_SCORE =58.57 WHERE EMPLOYEE_ID =12
UPDATE PRACTICE SET PERFORMES_SCORE =37.60 WHERE EMPLOYEE_ID =13
UPDATE PRACTICE SET PERFORMES_SCORE =10.00 WHERE EMPLOYEE_ID =14

---BETWEEN
 
SELECT*FROM PRACTICE WHERE EMPLOYEE_ID BETWEEN 1AND 5

	---IN 
SELECT*FROM PRACTICE WHERE EMPLOYEE_ID IN (4,13,5,8,10)

SELECT*FROM PRACTICE WHERE EMPLOYEE_ID !=2 AND EMPLOYEE_ID!=3


--AND OPERATORE


SELECT*FROM PRACTICE WHERE EMPLOYEE_ID =8 AND PERFORMES_SCORE =20.13

--OR

select *from practice where employee_id =2 or employee_id =10  or  employee_id =3

--like operatore

select*from practice where name like'a%'
select*from practice where name like'[a-g]%'

select *from practice where job_title like '[a-g]%'

select *from practice where job_title like '%[a-g]'\

exec sp_rename 'practice','names ','name'