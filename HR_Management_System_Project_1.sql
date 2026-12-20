Create database "HR Management System"

CREATE TABLE regions (
region_id INT PRIMARY KEY,
region_name VARCHAR (25) DEFAULT NULL
)

CREATE TABLE countries (
country_id CHAR (2) PRIMARY KEY,
country_name VARCHAR (40) DEFAULT NULL,
region_id INT NOT NULL,
FOREIGN KEY (region_id) REFERENCES regions (region_id) ON DELETE
CASCADE ON UPDATE CASCADE

CREATE TABLE locations (
location_id INT PRIMARY KEY,
street_address VARCHAR (40) DEFAULT NULL,
postal_code VARCHAR (12) DEFAULT NULL,
city VARCHAR (30) NOT NULL,
state_province VARCHAR (25) DEFAULT NULL,
country_id CHAR (2) NOT NULL,
FOREIGN KEY (country_id) REFERENCES countries (country_id) ON DELETE
CASCADE ON UPDATE CASCADE)

CREATE TABLE jobs (
job_id INT PRIMARY KEY,
job_title VARCHAR (35) NOT NULL,
min_salary DECIMAL (8, 2) DEFAULT NULL,
max_salary DECIMAL (8, 2) DEFAULT NULL)

CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR (30) NOT NULL,
location_id INT DEFAULT NULL,
FOREIGN KEY (location_id) REFERENCES locations (location_id) ON DELETE
CASCADE ON UPDATE CASCADE)

CREATE TABLE employees (
employee_id INT PRIMARY KEY,
first_name VARCHAR (20) DEFAULT NULL,
last_name VARCHAR (25) NOT NULL,
email VARCHAR (100) NOT NULL,
phone_number VARCHAR (20) DEFAULT NULL,
hire_date DATE NOT NULL,
job_id INT NOT NULL,salary DECIMAL (8, 2) NOT NULL,
manager_id INT DEFAULT NULL,
department_id INT DEFAULT NULL,
FOREIGN KEY (job_id) REFERENCES jobs (job_id) ON DELETE CASCADE ON
UPDATE CASCADE,
FOREIGN KEY (department_id) REFERENCES departments (department_id) ON
DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (manager_id) REFERENCES employees (employee_id))

CREATE TABLE dependents (
dependent_id INT PRIMARY KEY,
first_name VARCHAR (50) NOT NULL,
last_name VARCHAR (50) NOT NULL,
relationship VARCHAR (25) NOT NULL,
employee_id INT NOT NULL,
FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE
CASCADE ON UPDATE CASCADE)

INSERT INTO regions(region_id,region_name) VALUES (1,'Europe');
INSERT INTO regions(region_id,region_name)
VALUES (2,'Americas');
INSERT INTO regions(region_id,region_name)
VALUES (3,'Asia');
INSERT INTO regions(region_id,region_name)
VALUES (4,'Middle East and Africa')

INSERT INTO countries(country_id,country_name,region_id)
VALUES ('AR','Argentina',2);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('AU','Australia',3);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('BE','Belgium',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('BR','Brazil',2);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('CA','Canada',2);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('CH','Switzerland',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('CN','China',3);
INSERT INTO countries(country_id,country_name,region_id) 
VALUES ('DE','Germany',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('DK','Denmark',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('EG','Egypt',4);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('FR','France',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('HK','HongKong',3);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('IL','Israel',4);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('IN','India',3);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('IT','Italy',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('JP','Japan',3);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('KW','Kuwait',4);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('MX','Mexico',2);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('NG','Nigeria',4);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('NL','Netherlands',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('SG','Singapore',3);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('UK','United Kingdom',1);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('US','United States of America',2);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('ZM','Zambia',4);
INSERT INTO countries(country_id,country_name,region_id)
VALUES ('ZW','Zimbabwe',4)

INSERT INTO locations(location_id,street_address,postal_code,city,state_province,country_id)
VALUES (1400,'2014 Jabberwocky Rd','26192','Southlake','Texas','US');
INSERT INTO locations(location_id,street_address,postal_code,city,state_province,country_id)
VALUES (1500,'2011 Interiors Blvd','99236','South San Francisco','California','US');
INSERT INTO locations(location_id,street_address,postal_code,city,state_province,country_id)
VALUES (1700,'2004 Charade Rd','98199','Seattle','Washington','US');
INSERT INTO locations(location_id,street_address,postal_code,city,state_province,country_id)
VALUES (1800,'147 Spadina Ave','M5V 2L7','Toronto','Ontario','CA');
INSERT INTO locations(location_id,street_address,postal_code,city,state_province,country_id)
VALUES (2400,'8204 Arthur St',NULL,'London',NULL,'UK');
INSERT INTO locations(location_id,street_address,postal_code,city,state_province,country_id)
VALUES (2500,'Magdalen Centre, The Oxford Science Park','OX9 9ZB','Oxford','Oxford','UK');
INSERT INTO locations(location_id,street_address,postal_code,city,state_province,country_id)
VALUES (2700,'Schwanthalerstr. 7031','80925','Munich','Bavaria','DE')

INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (1,'Public Accountant',4200.00,9000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (2,'Accounting Manager',8200.00,16000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (3,'Administration Assistant',3000.00,6000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (4,'President',20000.00,40000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (5,'Administration Vice President',15000.00,30000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (6,'Accountant',4200.00,9000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (7,'Finance Manager',8200.00,16000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (8,'Human Resources Representative',4000.00,9000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (9,'Programmer',4000.00,10000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (10,'Marketing Manager',9000.00,15000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (11,'Marketing Representative',4000.00,9000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (12,'Public Relations Representative',4500.00,10500.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (13,'Purchasing Clerk',2500.00,5500.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (14,'Purchasing Manager',8000.00,15000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (15,'Sales Manager',10000.00,20000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (16,'Sales Representative',6000.00,12000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (17,'Shipping Clerk',2500.00,5500.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (18,'Stock Clerk',2000.00,5000.00);
INSERT INTO jobs(job_id,job_title,min_salary,max_salary)
VALUES (19,'Stock Manager',5500.00,8500.00);

INSERT INTO departments(department_id,department_name,location_id)
VALUES (1,'Administration',1700);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (2,'Marketing',1800);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (3,'Purchasing',1700);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (4,'Human Resources',2400);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (5,'Shipping',1500);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (6,'IT',1400);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (7,'Public Relations',2700);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (8,'Sales',2500);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (9,'Executive',1700);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (10,'Finance',1700);
INSERT INTO departments(department_id,department_name,location_id)
VALUES (11,'Accounting',1700);

INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (100,'Steven','King','steven.king@sqltutorial.org','515.123.4567','1987-06-17',4,24000.00,NULL,9);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (101,'Neena','Kochhar','neena.kochhar@sqltutorial.org','515.123.4568','1989-09-21',5,17000.00,100,9);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (102,'Lex','De Haan','lex.de haan@sqltutorial.org','515.123.4569','1993-01-13',5,17000.00,100,9)

INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (103,'Alexander','Hunold','alexander.hunold@sqltutorial.org','590.423.4567','1990-01-03',9,9000.00,102,6);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (104,'Bruce','Ernst','bruce.ernst@sqltutorial.org','590.423.4568','1991-05-21',9,6000.00,103,6);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (105,'David','Austin','david.austin@sqltutorial.org','590.423.4569','1997-06-25',9,4800.00,103,6);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (106,'Valli','Pataballa','valli.pataballa@sqltutorial.org','590.423.4560','1998-02-05',9,4800.00,103,6);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (107,'Diana','Lorentz','diana.lorentz@sqltutorial.org','590.423.5567','1999-02-07',9,4200.00,103,6);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (108,'Nancy','Greenberg','nancy.greenberg@sqltutorial.org','515.124.4569','1994-08-17',7,12000.00,101,10);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)VALUES (109,'Daniel','Faviet','daniel.faviet@sqltutorial.org','515.124.4169','1994-08-16',6,9000.00,108,10);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (110,'John','Chen','john.chen@sqltutorial.org','515.124.4269','1997-09-28',6,8200.00,108,10);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (111,'Ismael','Sciarra','ismael.sciarra@sqltutorial.org','515.124.4369','1997-09-30',6,7700.00,108,10);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (112,'Jose Manuel','Urman','jose manuel.urman@sqltutorial.org','515.124.4469','1998-03-07',6,7800.00,108,10);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (113,'Luis','Popp','luis.popp@sqltutorial.org','515.124.4567','1999-12-07',6,6900.00,108,10);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (114,'Den','Raphaely','den.raphaely@sqltutorial.org','515.127.4561','1994-12-07',14,11000.00,100,3);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (115,'Alexander','Khoo','alexander.khoo@sqltutorial.org','515.127.4562','1995-05-18',13,3100.00,114,3);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)VALUES (116,'Shelli','Baida','shelli.baida@sqltutorial.org','515.127.4563','1997-12-24',13,2900.00,114,3);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (117,'Sigal','Tobias','sigal.tobias@sqltutorial.org','515.127.4564','1997-07-24',13,2800.00,114,3);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (118,'Guy','Himuro','guy.himuro@sqltutorial.org','515.127.4565','1998-11-15',13,2600.00,114,3);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (119,'Karen','Colmenares','karen.colmenares@sqltutorial.org','515.127.4566','1999-08-10',13,2500.00,114,3);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)VALUES (120,'Matthew','Weiss','matthew.weiss@sqltutorial.org','650.123.1234','1996-07-18',19,8000.00,100,5);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (121,'Adam','Fripp','adam.fripp@sqltutorial.org','650.123.2234','1997-04-10',19,8200.00,100,5);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (122,'Payam','Kaufling','payam.kaufling@sqltutorial.org','650.123.3234','1995-05-01',19,7900.00,100,5);INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (123,'Shanta','Vollman','shanta.vollman@sqltutorial.org','650.123.4234','1997-10-10',19,6500.00,100,5);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (126,'Irene','Mikkilineni','irene.mikkilineni@sqltutorial.org','650.124.1224','1998-09-28',18,2700.00,120,5);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (145,'John','Russell','john.russell@sqltutorial.org',NULL,'1996-10-01',15,14000.00,100,8);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (146,'Karen','Partners','karen.partners@sqltutorial.org',NULL,'1997-01-05',15,13500.00,100,8);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (176,'Jonathon','Taylor','jonathon.taylor@sqltutorial.org',NULL,'1998-03-24',16,8600.00,100,8);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (177,'Jack','Livingston','jack.livingston@sqltutorial.org',NULL,'1998-04-23',16,8400.00,100,8);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (178,'Kimberely','Grant','kimberely.grant@sqltutorial.org',NULL,'1999-05-24',16,7000.00,100,8);INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (179,'Charles','Johnson','charles.johnson@sqltutorial.org',NULL,'2000-01-04',16,6200.00,100,8);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (192,'Sarah','Bell','sarah.bell@sqltutorial.org','650.501.1876','1996-02-04',17,4000.00,123,5);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (193,'Britney','Everett','britney.everett@sqltutorial.org','650.501.2876','1997-03-03',17,3900.00,123,5);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (200,'Jennifer','Whalen','jennifer.whalen@sqltutorial.org','515.123.4444','1987-09-17',3,4400.00,101,1);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (201,'Michael','Hartstein','michael.hartstein@sqltutorial.org','515.123.5555','1996-02-17',10,13000.00,100,2);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (202,'Pat','Fay','pat.fay@sqltutorial.org','603.123.6666','1997-08-17',11,6000.00,201,2);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (203,'Susan','Mavris','susan.mavris@sqltutorial.org','515.123.7777','1994-06-07',8,6500.00,101,4);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (204,'Hermann','Baer','hermann.baer@sqltutorial.org','515.123.8888','1994-06-07',12,10000.00,101,7);
INSERT INTO
employees(employee_id,first_name,last_name,email,phone_number,hire_date,job_id,salary,manager_id,department_id)
VALUES (205,'Shelley','Higgins','shelley.higgins@sqltutorial.org','515.123.8080','1994-06-07',2,12000.00,101,11);


INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (1,'Penelope','Gietz','Child',205);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (2,'Nick','Higgins','Child',205);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (3,'Ed','Whalen','Child',200);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (4,'Jennifer','King','Child',100);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (5,'Johnny','Kochhar','Child',101);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (6,'Bette','De Haan','Child',102);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (7,'Grace','Faviet','Child',109);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id) 
VALUES (8,'Matthew','Chen','Child',110);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (9,'Joe','Sciarra','Child',111);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (10,'Christian','Urman','Child',112);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (11,'Zero','Popp','Child',113);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (12,'Karl','Greenberg','Child',108);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (13,'Uma','Mavris','Child',203);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (14,'Vivien','Hunold','Child',103);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (15,'Cuba','Ernst','Child',104);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (16,'Fred','Austin','Child',105);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (17,'Helen','Pataballa','Child',106);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (18,'Dan','Lorentz','Child',107);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (19,'Bob','Hartstein','Child',201);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (20,'Lucille','Fay','Child',202);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (21,'Kirsten','Baer','Child',204);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (22,'Elvis','Khoo','Child',115);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (23,'Sandra','Baida','Child',116);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (24,'Cameron','Tobias','Child',117);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (25,'Kevin','Himuro','Child',118);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (26,'Rip','Colmenares','Child',119);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (27,'Julia','Raphaely','Child',114);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (28,'Woody','Russell','Child',145);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (29,'Alec','Partners','Child',146);
INSERT INTO dependents(dependent_id,first_name,last_name,relationship,employee_id)
VALUES (30,'Sandra','Taylor','Child',176);

TASK 1:

A. To get data from all the rows and columns in the employees table:

Select* from employees

B. select data from the employee id, first name, last name, and hire date of all rows in
the employees table

Select employee_id, first_name, last_name, hire_date from employees

C. to get the first name, last name, salary, and new salary:

Select first_name,last_name,salary,Round(salary*2,2) as "new salary" from employees

D. Increase the salary two times and named as New_SALARY from employees table

Alter Table employees add new_salary as (salary * 2)

2)WRITE A QUERY FOR ORDER BY STATEMENTS :-

A. returns the data from the employee id, first name, last name, hire date, and salary column of
the employees table

Select employee_id,first_name,last_name,hire_date,salary from employees

B. to sort employees by first names in alphabetical order:

Select first_name from employees order by first_name

C. to sort the employees by the first name in ascending order and the last name in descending order:

Select first_name,last_name from employees order by first_name asc, last_name desc

D. to sort employees by salary from high to low:

Select employee_id, first_name,last_name, salary from employees order by salary desc

E. to sort the employees by values in the hire_date column from:

Select employee_id, first_name,last_name, hire_date from employees order by hire_date 

F. sort the employees by the hire dates in descending order:

Select employee_id, first_name,last_name, hire_date from employees order by hire_date desc 

3)WRITE A QUERY FOR DISTINCT STATEMENTS :-

selects the salary data from the salary column of the employees table and sorts them from high to
low

select distinct employee_id, first_name,last_name, salary from employees order by salary desc

B. select unique values from the salary column of the employees table:

select distinct salary from employees

C. selects the job id and salary from the employees table:

Select distinct job_id,salary from employees

D. to remove the duplicate values in job id and salary:

Select distinct job_id, salary from employees

E. returns the distinct phone numbers of employees:

Select distinct employee_id, first_name,last_name, phone_number from employees

4)WRITE A QUERY FOR TOP N STATEMENTS :-

A. returns all rows in the employees table sorted by the first_name column.

select first_name from employees order by first_name

B. to return the first 5 rows in the result set returned by the SELECT clause

select top 5*  from employees order by first_name

C. to return five rows starting from the 4th row

Select * From employees Order by employee_id Offset 3 Rows Fetch next 5 Rows ONLY

D. gets the top five employees with the highest salaries.

Select top 5* from employees order by salary desc

E. to get employees who have the 2nd highest salary in the company

With RankedSalaries as (Select employee_id,first_name,last_name,salary,Dense_Rank() Over (Order by salary desc) as salary_rank From employees) Select employee_id,first_name,last_name,salary From RankedSalaries WHERE salary_rank = 2

5)WRITE A QUERY FOR WHERE CLAUSE and COMPARISON OPERATORS :-


A.
Select *  From employees Where salary > 14000 Order by salary desc

B.
Select * From employees Where department_id = 5

C.
Select * From employees Where last_name = 'chen'

D.
Select *  From employees Where hire_date > '1999-01-01'

E.
Select *  From employees Where year(hire_date) = 1999

F.
Select * From employees Where last_name = 'Himuro'

G
Select * From employees Where last_name like '%Himuro%'

H.
Select * From employees Where phone_number is null

I
Select * From employees Where department_id not in (8)

J
Select * From employees Where department_id not in (8,10)

K
Select * From employees Where salary >10000

L
Select * From employees Where department_id = 8 and salary > 10000

M
Select * From employees Where salary <10000

N
Select * From employees Where salary >=9000

O
Select * From employees Where salary <=9000

6.

A.
Create table Courses( "Course_id" int, "Course_name" varchar(max))
Select * from Courses

Alter table Courses add credit_hours int

B
Alter table Courses add fee int, max_limit int

C
Alter table Courses alter column fee int not null

D
Alter table Courses drop Column fee

E
Alter table Courses drop column max_limit, credit_hours

6. SQL foreign key constraint

CREATE TABLE projects (
 project_id INT PRIMARY KEY,
 project_name VARCHAR(255),
 start_date DATE NOT NULL,
 end_date DATE NOT NULL
)

CREATE TABLE project_milestones(
 milestone_id INT PRIMARY KEY,
 project_id INT,
 milestone_name VARCHAR(100)
)

Drop table project_milestones, projects

A
Create Table project_milestones (milestone_id Int Primary Key, project_id int References projects(project_id) on Delete CasCade on Update Cascade,milestone_name Varchar(100))

B.
Alter Table project_milestones Add Foreign Key (project_id) References projects(project_id) on Delete no action on update No Action

TASK 2:

Logical Operators and Special Operators

Part 1
A.
Select * From employees Where salary > 5000 AND salary < 7000

B
Select * From employees Where salary IN (7000, 8000)

C.
Select * From employees Where phone_number IS NULL

D
Select * From employees Where salary BETWEEN 9000 AND 12000

E
Select * From employees Where department_id IN (8, 9)

F
Select * From employees Where first_name like '%jo%'

G
Select * From employees Where first_name LIKE '_h%'

H
Select * From employees Where salary > All (Select salary From employees Where department_id = 8)

Part 2

A
SELECT * FROM employees WHERE salary > ALL (SELECT AVG(salary) FROM employees WHERE department_id IS NOT NULL GROUP BY department_id)

B
SELECT * FROM employees WHERE EXISTS (SELECT 1 FROM dependents WHERE dependents.employee_id = employees.employee_id)

C
SELECT * FROM employees WHERE salary BETWEEN 2500 AND 2900

D
SELECT * FROM employees WHERE salary NOT BETWEEN 2500 AND 2900

E
SELECT * FROM employees WHERE hire_date BETWEEN '1999-01-01' AND '2000-12-31'

F
SELECT * FROM employees WHERE hire_date NOT BETWEEN '1989-01-01' AND '1999-12-31'

G
SELECT * FROM employees WHERE YEAR(hire_date) BETWEEN 1990 AND 1993

Part 3

A
SELECT * FROM employees WHERE first_name LIKE '%Da%'

B
SELECT * FROM employees WHERE first_name LIKE '%er%'

C
SELECT * FROM employees WHERE last_name LIKE '%an%'

D
SELECT * FROM employees WHERE first_name LIKE 'Jo' OR first_name LIKE 'Jo_' OR first_name LIKE 'Jo__'

E
SELECT * FROM employees WHERE first_name LIKE '%' OR first_name LIKE '%_%'

F
SELECT * FROM employees WHERE first_name LIKE 'S%' AND first_name NOT LIKE '%Sh%'

Part 4

A
SELECT * FROM employees WHERE department_id = 5

B
SELECT * FROM employees WHERE department_id = 5 AND NOT salary > 5000

C
SELECT * FROM employees WHERE department_id NOT IN (1, 2, 3)

D
SELECT * FROM employees WHERE first_name NOT LIKE '%D%'

E
SELECT * FROM employees WHERE salary NOT BETWEEN 1000 AND 5000

Part 5

A
SELECT * FROM employees WHERE NOT EXISTS (SELECT 1 FROM dependents  WHERE dependents.employee_id = employees.employee_id)

B
SELECT * FROM employees WHERE phone_number IS NULL

C
SELECT * FROM employees WHERE phone_number IS NOT NULL

TASK 3:

A
SELECT * FROM departments WHERE department_id IN (1, 2, 3)

B
SELECT *, departments.department_name FROM employees INNER JOIN departments ON employees.department_id = departments.department_id WHERE employees.department_id IN (1, 2, 3)

C
SELECT employees.first_name, employees.last_name, jobs.job_title, departments.department_name FROM employees INNER JOIN jobs ON employees.job_id = jobs.job_id INNER JOIN departments ON employees.department_id = departments.department_id WHERE departments.department_id IN (1, 2, 3)

SQL LEFT JOIN clause

A
SELECT country_id, country_name FROM countries WHERE country_id IN ('US', 'UK', 'CN')

B
SELECT * FROM locations INNER JOIN countries ON locations.country_id = countries.country_id WHERE countries.country_id IN ('US', 'UK', 'CN')

C
SELECT countries.country_id, countries.country_name, locations.location_id, locations.street_address, locations.city FROM countries LEFT JOIN locations ON countries.country_id = locations.country_id

D
SELECT countries.country_id, countries.country_name FROM countries LEFT JOIN locations ON countries.country_id = locations.country_id WHERE locations.location_id IS NULL

SQL self-join

A
SELECT regions.region_id, regions.region_name, Countries.country_name,locations.location_id,locations.city,locations.street_address FROM regions INNER JOIN countries ON regions.region_id = countries.region_id INNER JOIN locations ON countries.country_id = locations.country_id

B
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee,CONCAT(m.first_name, ' ', m.last_name) AS manager FROM employees e INNER JOIN employees m ON e.manager_id = m.employee_id

C
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee, CONCAT(m.first_name, ' ', m.last_name) AS manager FROM employees e LEFT JOIN employees m ON e.manager_id = m.employee_id


SQL FULL OUTER JOIN clause

CREATE TABLE fruits (
fruit_id INT PRIMARY KEY,
fruit_name VARCHAR (255) NOT NULL,
basket_id INTEGER
);
CREATE TABLE baskets (
basket_id INT PRIMARY KEY,
basket_name VARCHAR (255) NOT NULL
)

INSERT INTO baskets (basket_id, basket_name)
VALUES
(1, 'A'),
(2, 'B'),
(3, 'C')

INSERT INTO fruits (
fruit_id,
fruit_name,
basket_id
)
VALUES
(1, 'Apple', 1),
(2, 'Orange', 1),
(3, 'Banana', 2),
(4, 'Strawberry', NULL)

A
SELECT baskets.basket_id,baskets.basket_name,fruits.fruit_id,fruits.fruit_name FROM baskets FULL OUTER JOIN fruits ON baskets.basket_id = fruits.basket_id

B
SELECT * FROM baskets LEFT JOIN fruits ON baskets.basket_id = fruits.basket_id WHERE fruits.fruit_id IS NULL

C
SELECT * FROM fruits WHERE fruits.basket_id IS NULL

SQL CROSS JOIN clause

CREATE TABLE sales_organization (
sales_org_id INT PRIMARY KEY,
sales_org VARCHAR (255)
)

CREATE TABLE sales_channel (
channel_id INT PRIMARY KEY,
channel VARCHAR (255))

INSERT INTO sales_organization (sales_org_id, sales_org)
VALUES
(1, 'Domestic'),
(2, 'Export')

INSERT INTO sales_channel (channel_id, channel)
VALUES
(1, 'Wholesale'),
(2, 'Retail'),
(3, 'eCommerce'),
(4, 'TV Shopping')

A
SELECT sales_organization.sales_org, sales_channel.channel FROM sales_organization CROSS JOIN sales_channel

TASK 4

SQL GROUP BY clause

A
SELECT department_id FROM employees GROUP BY department_id

B
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id

C
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id

D
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id ORDER BY employee_count DESC

E
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id HAVING COUNT(*) > 5

F
SELECT department_id, MIN(salary) AS min_salary, MAX(salary) AS max_salary, AVG(salary) AS avg_salary FROM employees GROUP BY department_id

G
SELECT department_id, SUM(salary) AS total_salary FROM employees GROUP BY department_id

H
SELECT department_id, job_id, COUNT(*) AS employee_count, AVG(salary) AS avg_salary FROM employees GROUP BY department_id, job_id

SQL HAVING clause

A
SELECT manager_id, COUNT(*) AS direct_reports FROM employees WHERE manager_id IS NOT NULL GROUP BY manager_id

B
SELECT manager_id, COUNT(*) AS direct_reports FROM employees WHERE manager_id IS NOT NULL GROUP BY manager_id HAVING COUNT(*) >= 5

C
SELECT department_id, SUM(salary) AS total_salary FROM employees GROUP BY department_id HAVING SUM(salary) BETWEEN 20000 AND 30000

D
SELECT department_id, MIN(salary) AS min_salary FROM employees GROUP BY department_id HAVING MIN(salary) > 10000

E
SELECT department_id, AVG(salary) AS avg_salary FROM employees GROUP BY department_id HAVING AVG(salary) BETWEEN 5000 AND 7000

TASK 5 (Other Queries)

1)SQL UNION operator

SELECT first_name, last_name FROM employees UNION SELECT first_name, last_name FROM dependents

2)SQL INTERSECT operator

SELECT employee_id FROM employees INTERSECT SELECT employee_id FROM dependents ORDER BY employee_id DESC

3)SQL EXISTS operator

A
SELECT * FROM employees WHERE EXISTS (SELECT 1 FROM dependents WHERE dependents.employee_id = employees.employee_id)

B
SELECT * FROM employees WHERE NOT EXISTS (SELECT 1 FROM dependents WHERE dependents.employee_id = employees.employee_id)

4) SQL CASE expression

A
SELECT employee_id, first_name, last_name, hire_date,2000 - YEAR(hire_date) AS years_of_service, CASE 2000 - YEAR(hire_date) WHEN 1 THEN '1 Year Anniversary'ELSE CONCAT(2000 - YEAR(hire_date), ' Years Anniversary') END AS anniversary_status FROM employees

B
SELECT employee_id, first_name, last_name, salary, CASE WHEN salary < 3000 THEN 'Low' WHEN salary <= 5000 THEN 'Average' ELSE 'High' END AS salary_level FROM employees

5) UPDATE Statement

A
UPDATE employees SET last_name = 'Lopez' WHERE employee_id = 192

B
UPDATE dependents SET dependents.last_name = employees.last_name FROM dependents INNER JOIN employees ON dependents.employee_id = employees.employee_id

FINAL TASK (Advanced Queries)

SQL SUBQUERY 

A
SELECT employee_id, first_name, last_name, department_id FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location_id = 1700) ORDER BY first_name, last_name

B
SELECT employee_id, first_name, last_name, department_id FROM employees WHERE department_id NOT IN (SELECT department_id FROM departments WHERE location_id = 1700)

C
SELECT * FROM employees WHERE salary = (SELECT MAX(salary) FROM employees)

D
SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees)

E
SELECT * FROM departments WHERE department_id IN (SELECT DISTINCT department_id FROM employees WHERE salary > 10000)

F
SELECT * FROM departments WHERE department_id NOT IN (SELECT DISTINCT department_id FROM employees WHERE salary > 10000 AND department_id IS NOT NULL)

G
SELECT department_id, MIN(salary) AS lowest_salary FROM employees GROUP BY department_id

H
SELECT * FROM employees WHERE salary > ALL (SELECT MIN(salary) FROM employees WHERE department_id IS NOT NULL GROUP BY department_id)

I
SELECT * FROM employees WHERE salary >= ALL (SELECT MAX(salary) FROM employees WHERE department_id IS NOT NULL GROUP BY department_id)

J
SELECT department_id, AVG(salary) AS avg_salary FROM employees GROUP BY department_id

K
SELECT AVG(dept_avg) AS avg_of_department_averages FROM (SELECT AVG(salary) AS dept_avg FROM employees GROUP BY department_id) AS dept_averages

L
SELECT employee_id,first_name,last_name,salary,(SELECT AVG(salary) FROM employees) AS avg_salary,salary - (SELECT AVG(salary) FROM employees) AS salary_difference FROM employees

