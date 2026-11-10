DROP DATABASE IF EXISTS route_corp; 
CREATE DATABASE route_corp; 
USE route_corp; 
CREATE TABLE departments ( 
 dept_id INT PRIMARY KEY, 
 dept_name VARCHAR(30) NOT NULL UNIQUE, 
 location VARCHAR(30) NOT NULL 
); 
CREATE TABLE employees ( 
 emp_id INT PRIMARY KEY AUTO_INCREMENT, 
 first_name VARCHAR(30) NOT NULL, 
 last_name VARCHAR(30) NOT NULL, 
 email VARCHAR(60) NOT NULL UNIQUE, 
 phone CHAR(10) NOT NULL, 
 city VARCHAR(30) NOT NULL, 
 dept_id INT NOT NULL, 
 job_title VARCHAR(40) NOT NULL, 
 salary DECIMAL(10,2) NOT NULL CHECK (salary > 0), 
 bonus_pct DECIMAL(4,2) DEFAULT 0, 
 join_date DATE NOT NULL, 
 status ENUM('Active','On Leave','Resigned') DEFAULT 'Active', 
 FOREIGN KEY (dept_id) REFERENCES departments(dept_id) 
); 
INSERT INTO departments VALUES 
(1, 'IT', 'Trivandrum'), 
(2, 'HR', 'Kochi'), 
(3, 'Sales', 'Kochi'), 
(4, 'Finance', 'Kottayam'), 
(5, 'Marketing', 'Bengaluru'); 
INSERT INTO employees 
(first_name, last_name, email, phone, city, dept_id, job_title, salary, bonus_pct, join_date, status) VALUES ('Arun','Kumar','arun.kumar@routecorp.com','9847012345','Trivandrum',1,'Software Developer',62000,5.00,'2021-06-14','Active'), ('Meera','Nair','meera.nair@routecorp.com','9895123456','Kochi',2,'HR Executive',38000,2.50,'2022-01-10','Active'), ('Rahul','Menon','rahul.menon@gmail.com','9446234567','Kochi',3,'Sales Manager',75000,10.00,'2019-03-25','Active'), ('Sneha','Pillai','sneha.pillai@routecorp.com','9961345678','Trivandrum',4,'Accountant',45000,3.00,'2020-08-01','Active'), ('Vishnu','Prasad','vishnu.p@yahoo.com','9744456789','Kozhikode',1,'Data Analyst',52000,4.00,'2022-07-18','Active'), ('Anjali','Das','anjali.das@routecorp.com','9633567890','Trivandrum',5,'Content Strategist',41000,2.00,'2023-02-06','On Leave'), ('Farhan','Ali','farhan.ali@routecorp.com','9540678901','Bengaluru',1,'Senior Developer',95000,8.00,'2018-11-12','Active'), ('Divya','Raj','divya.raj@gmail.com','9388789012','Kochi',3,'Sales Executive',33000,6.00,'2023-09-04','Active'), ('Joseph','Thomas','joseph.thomas@routecorp.com','9072890123','Kottayam',4,'Finance Manager',82000,7.50,'2017-05-22','Active'), ('Lakshmi','Menon','lakshmi.menon@routecorp.com','9846901234','Trivandrum',2,'HR Manager',68000,5.00,'2019-10-14','Active'), ('Kiran','Babu','kiran.babu@outlook.com','9567012398','Kozhikode',5,'Marketing Manager',72000,6.00,'2020-01-20','Resigned'), ('Neha','Sharma','neha.sharma@routecorp.com','9811123450','Bengaluru',1,'QA Engineer',48000,3.50,'2022-04-11','Active'), ('Sajith','Kumar','sajith.kumar@routecorp.com','9745234501','Kochi',3,'Sales Executive',35000,5.50,'2024-01-08','Active'), ('Reshma','Joy','reshma.joy@gmail.com','9496345012','Kottayam',4,'Accountant',43000,3.00,'2021-12-03','Active'), ('Anand','Krishnan','anand.k@routecorp.com','9809456123','Trivandrum',1,'DevOps Engineer',78000,6.50,'2019-07-29','On Leave'), ('Pooja','Varma','pooja.varma@routecorp.com','9387567234','Kochi',5,'Graphic Designer',36000,0,'2024-03-18','Active'), ('Gokul','Raj','gokul.raj@yahoo.com','9072678345','Trivandrum',3,'Sales Executive',31000,4.50,'2024-06-24','Resigned'), ('Teena','Mathew','teena.mathew@routecorp.com','9846789456','Kottayam',2,'Recruiter',37000,2.50,'2023-05-15','Active'), ('Imran','Khan','imran.khan@routecorp.com','9633890567','Bengaluru',3,'Regional Sales Head',98000,12.00,'2016-09-05','Active'), ('Sreya','Nambiar','sreya.nambiar@routecorp.com','9744901678','Kochi',1,'Data Analyst',54000,4.00,'2021-02-22','Active'); 
DROP DATABASE IF EXISTS route_corp;
CREATE DATABASE route_corp;
USE route_corp;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30) NOT NULL UNIQUE,
    location VARCHAR(30) NOT NULL
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(60) NOT NULL UNIQUE,
    phone CHAR(10) NOT NULL,
    city VARCHAR(30) NOT NULL,
    dept_id INT NOT NULL,
    job_title VARCHAR(40) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0),
    bonus_pct DECIMAL(4,2) DEFAULT 0,
    join_date DATE NOT NULL,
    status ENUM('Active','On Leave','Resigned') DEFAULT 'Active',
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments VALUES
(1, 'IT', 'Trivandrum'),
(2, 'HR', 'Kochi'),
(3, 'Sales', 'Kochi'),
(4, 'Finance', 'Kottayam'),
(5, 'Marketing', 'Bengaluru');

INSERT INTO employees
(first_name, last_name, email, phone, city, dept_id, job_title, salary, bonus_pct, join_date, status) VALUES
('Arun','Kumar','arun.kumar@routecorp.com','9847012345','Trivandrum',1,'Software Developer',62000,5.00,'2021-06-14','Active'),
('Meera','Nair','meera.nair@routecorp.com','9895123456','Kochi',2,'HR Executive',38000,2.50,'2022-01-10','Active'),
('Rahul','Menon','rahul.menon@gmail.com','9446234567','Kochi',3,'Sales Manager',75000,10.00,'2019-03-25','Active'),
('Sneha','Pillai','sneha.pillai@routecorp.com','9961345678','Trivandrum',4,'Accountant',45000,3.00,'2020-08-01','Active'),
('Vishnu','Prasad','vishnu.p@yahoo.com','9744456789','Kozhikode',1,'Data Analyst',52000,4.00,'2022-07-18','Active'),
('Anjali','Das','anjali.das@routecorp.com','9633567890','Trivandrum',5,'Content Strategist',41000,2.00,'2023-02-06','On Leave'),
('Farhan','Ali','farhan.ali@routecorp.com','9540678901','Bengaluru',1,'Senior Developer',95000,8.00,'2018-11-12','Active'),
('Divya','Raj','divya.raj@gmail.com','9388789012','Kochi',3,'Sales Executive',33000,6.00,'2023-09-04','Active'),
('Joseph','Thomas','joseph.thomas@routecorp.com','9072890123','Kottayam',4,'Finance Manager',82000,7.50,'2017-05-22','Active'),
('Lakshmi','Menon','lakshmi.menon@routecorp.com','9846901234','Trivandrum',2,'HR Manager',68000,5.00,'2019-10-14','Active'),
('Kiran','Babu','kiran.babu@outlook.com','9567012398','Kozhikode',5,'Marketing Manager',72000,6.00,'2020-01-20','Resigned'),
('Neha','Sharma','neha.sharma@routecorp.com','9811123450','Bengaluru',1,'QA Engineer',48000,3.50,'2022-04-11','Active'),
('Sajith','Kumar','sajith.kumar@routecorp.com','9745234501','Kochi',3,'Sales Executive',35000,5.50,'2024-01-08','Active'),
('Reshma','Joy','reshma.joy@gmail.com','9496345012','Kottayam',4,'Accountant',43000,3.00,'2021-12-03','Active'),
('Anand','Krishnan','anand.k@routecorp.com','9809456123','Trivandrum',1,'DevOps Engineer',78000,6.50,'2019-07-29','On Leave'),
('Pooja','Varma','pooja.varma@routecorp.com','9387567234','Kochi',5,'Graphic Designer',36000,0,'2024-03-18','Active'),
('Gokul','Raj','gokul.raj@yahoo.com','9072678345','Trivandrum',3,'Sales Executive',31000,4.50,'2024-06-24','Resigned'),
('Teena','Mathew','teena.mathew@routecorp.com','9846789456','Kottayam',2,'Recruiter',37000,2.50,'2023-05-15','Active'),
('Imran','Khan','imran.khan@routecorp.com','9633890567','Bengaluru',3,'Regional Sales Head',98000,12.00,'2016-09-05','Active'),
('Sreya','Nambiar','sreya.nambiar@routecorp.com','9744901678','Kochi',1,'Data Analyst',54000,4.00,'2021-02-22','Active');
-- 5. Add blood group column
ALTER TABLE employees
ADD COLUMN blood_group VARCHAR(5);

-- 6. Increase job_title size to 60
ALTER TABLE employees
MODIFY COLUMN job_title VARCHAR(60) NOT NULL;

-- 7. Rename location to office_city
ALTER TABLE departments
RENAME COLUMN location TO office_city;
-- 8. Remove the blood group column
ALTER TABLE employees
DROP COLUMN blood_group;
-- 9. Names, city and salary of everyone in Kochi
SELECT first_name, last_name, city, salary
FROM employees
WHERE city = 'Kochi';
-- 10. Distinct cities
SELECT DISTINCT city
FROM employees;
-- 11. Sales employees earning more than 34,000
SELECT e.*FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'Sales' AND e.salary > 34000;
-- 12. In Bengaluru or earning above 80,000
SELECT *FROM employees WHERE city = 'Bengaluru' OR salary > 80000;
-- 13. Not currently Active
SELECT *FROM employees WHERE status <> 'Active';
-- 14. Joined between Jan 2021 and Dec 2022
SELECT *FROM employees WHERE join_date BETWEEN '2021-01-01' AND '2022-12-31';
-- 15. Salary between 40,000 and 60,000
SELECT *FROM employees WHERE salary BETWEEN 40000 AND 60000;
-- 16. Kochi, Kottayam or Kozhikode only
SELECT *FROM employees WHERE city IN ('Kochi', 'Kottayam', 'Kozhikode');
-- 17. First name starts with 'S'
SELECT *FROM employees WHERE first_name LIKE 'S%';
-- 18. Non-company email
SELECT *FROM employees WHERE email NOT LIKE '%routecorp.com';
-- 19. Last name contains "Menon" or job title contains "Manager"
SELECT *FROM employees WHERE last_name LIKE '%Menon%' OR job_title LIKE '%Manager%';
-- 20. Highest to lowest salary, earlier joiner first on ties
SELECT *FROM employees ORDER BY salary DESC, join_date ASC;
-- 21. Top 3 highest paid
SELECT *FROM employees ORDER BY salary DESC LIMIT 3;
-- 22. 5 most recently joined
SELECT *FROM employees ORDER BY join_date DESC LIMIT 5;
-- 23. Active IT employees, salary > 50,000, bonus >= 4%, sorted by name
SELECT e.* FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.status = 'Active'
  AND d.dept_name = 'IT'
  AND e.salary > 50000
  AND e.bonus_pct >= 4
ORDER BY e.first_name, e.last_name;

-- 24. Full Name and city separated by " | "
SELECT CONCAT(first_name, ' ', last_name) AS 'Full Name',
       CONCAT(first_name, ' ', last_name, ' | ', city) AS name_city
FROM employees;
-- 25. Name with 3-letter city code in capitals
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       UPPER(LEFT(city, 3)) AS city_code
FROM employees;
-- 26. Name with last 4 digits of phone only
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
       RIGHT(phone, 4) AS phone_last4
FROM employees;
-- 27. Email with routecorp.com replaced by route.in
SELECT email,
       REPLACE(email, 'routecorp.com', 'route.in') AS new_email
FROM employees;
-- 28. Job title with "Executive" shortened to "Exec"
SELECT job_title,
       REPLACE(job_title, 'Executive', 'Exec') AS short_title
FROM employees;
-- 29. Bonus amount rounded to the nearest rupee
SELECT first_name, last_name, salary, bonus_pct,
       ROUND(salary * bonus_pct / 100, 0) AS bonus_amount
FROM employees;
-- 30. Salary in thousands: rounded down and rounded up
SELECT first_name, last_name, salary,
       FLOOR(salary / 1000) AS salary_k_down,
       CEIL(salary / 1000)  AS salary_k_up
FROM employees;
-- 31. Salary after 3 years of 10% yearly increase (everyone, including Arun Kumar)
SELECT first_name, last_name, salary,
       ROUND(salary * POWER(1.10, 3), 2) AS salary_after_3_years
FROM employees;
-- 32. Salary index = square root of salary, 2 decimals
SELECT first_name, last_name, salary,
       ROUND(SQRT(salary), 2) AS salary_index
FROM employees;
-- 33. 5% raise for everyone in IT
UPDATE employees
SET salary = ROUND(salary * 1.05, 2)
WHERE dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'IT');
-- 34. Anjali Das has returned from leave. Update her status, and also give her a bonus of 3%.
update employees 
set status ='active',
 bonus_pct=bonus_pct*1.03 
 where first_name='anjali'and 
 last_name='das';
set sql_safe_updates=0;
-- 35. Change the status of all employees who joined before 2018 to "Active" (in case it was missed).
update employees set status='active'WHERE join_date < '2018-01-01';
-- 36. Delete the employees who have resigned and have no leave requests.
-- 37. HR decides to wipe all test leave requests and start fresh. Clear that table completely but keep its structure.
TRUNCATE TABLE leave_request;
describe leave_request;