CREATE DATABASE IF NOT EXISTS tech_company DEFAULT CHARACTER SET utf8;
USE tech_company;
DROP TABLE if exists employees;
DROP TABLE if exists departments;

CREATE TABLE departments (
                             department_number INTEGER,
                             department_name VARCHAR(30),
                             office_location VARCHAR(30),
                             PRIMARY KEY (department_number)
);

CREATE TABLE employees (
                           employee_number INTEGER,
                           employee_name VARCHAR(30),
                           job_title VARCHAR(30),
                           manager_id INTEGER,
                           hire_date DATE,
                           salary DECIMAL(10,2),
                           commission DECIMAL(10,2),
                           department_number INTEGER,
                           PRIMARY KEY (employee_number),
                           FOREIGN KEY (department_number) REFERENCES departments(department_number)
);


INSERT INTO departments (department_number, department_name, office_location) VALUES (10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO departments (department_number, department_name, office_location) VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO departments (department_number, department_name, office_location) VALUES (30, 'SALES', 'CHICAGO');
INSERT INTO departments (department_number, department_name, office_location) VALUES (40, 'OPERATIONS', 'BOSTON');

INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7521, 'WARD', 'SALESMAN', 7698, '1981-02-22',  1250, 500, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, NULL);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);

SELECT employee_number
FROM employees
WHERE employee_name = 'MARTIN';

SELECT *
FROM employees
WHERE salary > 1500;

SELECT employee_name
FROM employees
WHERE job_title = 'SALESMAN'
  AND salary > 1300;

SELECT *
FROM employees
WHERE job_title != 'SALESMAN';

SELECT *
FROM employees
ORDER BY salary DESC;
COMMIT;

SELECT *
FROM departments
ORDER BY office_location;

SELECT department_name
FROM departments
WHERE office_location = 'NEW YORK';

SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S';

SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S'
  AND job_title = 'MANAGER';

SELECT department_number, COUNT(*) AS number_of_employees
FROM employees
GROUP BY department_number;


SELECT COUNT(*)
FROM employees;


SELECT SUM(salary)
FROM employees;

SELECT AVG(salary)
FROM employees
WHERE department_number = 20;

SELECT DISTINCT job_title
FROM employees;

SELECT department_number, COUNT(*)
FROM employees
GROUP BY department_number;

SELECT SUM(salary + IFNULL(commission,0)) AS total_pay
FROM employees;

SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

SELECT *
FROM employees
         INNER JOIN departments

                    ON employees.department_number = departments.department_number;

SELECT employees.employee_name, departments.department_name
FROM employees
         INNER JOIN departments
                    ON employees.department_number = departments.department_number
ORDER BY employee_name ASC;
SELECT employees.employee_name, departments.department_name
FROM employees
         LEFT JOIN departments

                ON employees.department_number = departments.department_number;
SELECT departments.department_name, COUNT(employees.employee_number)
FROM employees
         RIGHT JOIN departments
                    ON departments.department_number = employees.department_number
GROUP BY departments.department_name;

SELECT department_number, COUNT(department_number) AS number_of_employees
FROM employees
GROUP BY department_number
HAVING COUNT(department_number) > 3;

CREATE TABLE leaders (
                         leader_number INT PRIMARY KEY,
                         leader_name VARCHAR(30)
);

CREATE TABLE employees_leaders (
                                   employee_number INT,
                                   leader_number INT,
                                   PRIMARY KEY (employee_number, leader_number),
                                   FOREIGN KEY (employee_number) REFERENCES employees(employee_number),
                                   FOREIGN KEY (leader_number) REFERENCES leaders(leader_number)
);

INSERT INTO leaders VALUES (1, 'TEAM_LEAD_A');
INSERT INTO leaders VALUES (2, 'TEAM_LEAD_B');

INSERT INTO employees_leaders VALUES (7369, 1);
INSERT INTO employees_leaders VALUES (7499, 1);
INSERT INTO employees_leaders VALUES (7521, 2);


SELECT employees.employee_name, leaders.leader_name
FROM employees
         JOIN employees_leaders
              ON employees.employee_number = employees_leaders.employee_number
         JOIN leaders
              ON employees_leaders.leader_number = leaders.leader_number;