-- ============================================================
-- HR Employee Data Analysis — Database Schema & Sample Data
-- Author: Data Science Project
-- Database: MySQL / PostgreSQL compatible
-- ============================================================

-- ── Create Database ──────────────────────────────────────────
CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

-- ── Drop tables if they exist ────────────────────────────────
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ============================================================
-- TABLE 1: Departments
-- ============================================================
CREATE TABLE departments (
    dept_id       INT PRIMARY KEY,
    dept_name     VARCHAR(50) NOT NULL,
    location      VARCHAR(50),
    manager_id    INT
);

INSERT INTO departments VALUES
(1,  'Engineering',       'Hyderabad',  101),
(2,  'Data Science',      'Bangalore',  102),
(3,  'Human Resources',   'Mumbai',     103),
(4,  'Sales',             'Delhi',      104),
(5,  'Finance',           'Hyderabad',  105),
(6,  'Marketing',         'Bangalore',  106),
(7,  'Customer Support',  'Chennai',    107),
(8,  'Product',           'Pune',       108);

-- ============================================================
-- TABLE 2: Employees
-- ============================================================
CREATE TABLE employees (
    emp_id         INT PRIMARY KEY,
    first_name     VARCHAR(50),
    last_name      VARCHAR(50),
    gender         VARCHAR(10),
    age            INT,
    dept_id        INT,
    job_title      VARCHAR(60),
    hire_date      DATE,
    employment_status VARCHAR(20),   -- Active / Resigned / Terminated
    education      VARCHAR(30),      -- Bachelor / Master / PhD
    city           VARCHAR(40),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO employees VALUES
(101,'Arjun',    'Sharma',   'Male',   34, 1, 'Senior Engineer',       '2018-03-15', 'Active',     'Master',   'Hyderabad'),
(102,'Priya',    'Nair',     'Female', 31, 2, 'Data Scientist',         '2019-07-01', 'Active',     'Master',   'Bangalore'),
(103,'Rohit',    'Verma',    'Male',   45, 3, 'HR Manager',             '2015-01-10', 'Active',     'Bachelor', 'Mumbai'),
(104,'Sneha',    'Pillai',   'Female', 29, 4, 'Sales Executive',        '2020-06-20', 'Active',     'Bachelor', 'Delhi'),
(105,'Vikram',   'Rao',      'Male',   50, 5, 'Finance Head',           '2012-09-05', 'Active',     'Master',   'Hyderabad'),
(106,'Divya',    'Mehta',    'Female', 27, 6, 'Marketing Analyst',      '2021-02-14', 'Active',     'Bachelor', 'Bangalore'),
(107,'Kiran',    'Reddy',    'Male',   38, 7, 'Support Lead',           '2017-11-30', 'Active',     'Bachelor', 'Chennai'),
(108,'Ananya',   'Singh',    'Female', 33, 8, 'Product Manager',        '2019-04-22', 'Active',     'Master',   'Pune'),
(109,'Suresh',   'Kumar',    'Male',   41, 1, 'Tech Lead',              '2016-08-18', 'Active',     'Master',   'Hyderabad'),
(110,'Meera',    'Joshi',    'Female', 26, 2, 'Junior Data Analyst',    '2022-01-10', 'Active',     'Bachelor', 'Bangalore'),
(111,'Ravi',     'Gupta',    'Male',   36, 4, 'Sales Manager',          '2018-05-12', 'Resigned',   'Bachelor', 'Delhi'),
(112,'Pooja',    'Iyer',     'Female', 30, 1, 'Software Engineer',      '2020-09-01', 'Active',     'Bachelor', 'Hyderabad'),
(113,'Amit',     'Desai',    'Male',   44, 5, 'Senior Accountant',      '2014-03-25', 'Active',     'Master',   'Mumbai'),
(114,'Lakshmi',  'Patel',    'Female', 28, 6, 'Content Strategist',     '2021-07-19', 'Active',     'Bachelor', 'Bangalore'),
(115,'Nikhil',   'Bose',     'Male',   35, 8, 'UX Designer',            '2019-10-08', 'Terminated', 'Bachelor', 'Pune'),
(116,'Kavya',    'Nambiar',  'Female', 32, 2, 'ML Engineer',            '2020-03-15', 'Active',     'PhD',      'Bangalore'),
(117,'Sanjay',   'Tiwari',   'Male',   48, 3, 'Recruiter',              '2013-06-20', 'Active',     'Bachelor', 'Mumbai'),
(118,'Deepa',    'Krishnan', 'Female', 25, 7, 'Support Analyst',        '2022-08-01', 'Active',     'Bachelor', 'Chennai'),
(119,'Manoj',    'Chandra',  'Male',   39, 1, 'DevOps Engineer',        '2017-12-11', 'Resigned',   'Master',   'Hyderabad'),
(120,'Swathi',   'Agarwal',  'Female', 37, 5, 'Financial Analyst',      '2016-04-05', 'Active',     'Master',   'Delhi'),
(121,'Pranav',   'Menon',    'Male',   29, 2, 'Data Engineer',          '2021-09-14', 'Active',     'Bachelor', 'Bangalore'),
(122,'Reshma',   'Saxena',   'Female', 43, 4, 'Regional Sales Head',    '2014-07-22', 'Active',     'Master',   'Delhi'),
(123,'Gaurav',   'Pandey',   'Male',   31, 6, 'SEO Specialist',         '2020-11-30', 'Active',     'Bachelor', 'Bangalore'),
(124,'Shruti',   'Das',      'Female', 27, 7, 'Customer Success Exec',  '2022-03-07', 'Active',     'Bachelor', 'Chennai'),
(125,'Tejas',    'Shah',     'Male',   33, 8, 'Business Analyst',       '2019-06-17', 'Terminated', 'Master',   'Pune'),
(126,'Nandini',  'Rathi',    'Female', 46, 3, 'HR Director',            '2011-02-28', 'Active',     'Master',   'Mumbai'),
(127,'Abhijit',  'More',     'Male',   30, 1, 'Backend Developer',      '2021-04-19', 'Active',     'Bachelor', 'Hyderabad'),
(128,'Pallavi',  'Ghosh',    'Female', 24, 6, 'Junior Designer',        '2023-01-09', 'Active',     'Bachelor', 'Bangalore'),
(129,'Harish',   'Nair',     'Male',   55, 5, 'CFO',                    '2009-08-15', 'Active',     'PhD',      'Mumbai'),
(130,'Smitha',   'Pillai',   'Female', 34, 4, 'Inside Sales Rep',       '2020-02-24', 'Resigned',   'Bachelor', 'Delhi');

-- ============================================================
-- TABLE 3: Salaries
-- ============================================================
CREATE TABLE salaries (
    salary_id     INT PRIMARY KEY AUTO_INCREMENT,
    emp_id        INT,
    base_salary   DECIMAL(10,2),
    bonus         DECIMAL(10,2),
    year          INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

INSERT INTO salaries (emp_id, base_salary, bonus, year) VALUES
(101, 120000, 15000, 2023),(102, 110000, 12000, 2023),(103,  90000,  9000, 2023),
(104,  55000,  5500, 2023),(105, 160000, 20000, 2023),(106,  65000,  6000, 2023),
(107,  75000,  7000, 2023),(108, 130000, 14000, 2023),(109, 140000, 16000, 2023),
(110,  50000,  4000, 2023),(111,  70000,  7000, 2023),(112,  85000,  8500, 2023),
(113, 100000, 10000, 2023),(114,  60000,  5500, 2023),(115,  72000,  6000, 2023),
(116, 125000, 13000, 2023),(117,  68000,  6500, 2023),(118,  48000,  3500, 2023),
(119,  95000,  9500, 2023),(120,  98000,  9800, 2023),(121,  80000,  7500, 2023),
(122, 115000, 12000, 2023),(123,  58000,  5000, 2023),(124,  46000,  3000, 2023),
(125,  88000,  8000, 2023),(126, 145000, 18000, 2023),(127,  78000,  7000, 2023),
(128,  42000,  3000, 2023),(129, 200000, 30000, 2023),(130,  52000,  4500, 2023);

-- ============================================================
-- TABLE 4: Performance Reviews
-- ============================================================
CREATE TABLE performance_reviews (
    review_id     INT PRIMARY KEY AUTO_INCREMENT,
    emp_id        INT,
    review_year   INT,
    rating        DECIMAL(3,1),   -- 1.0 to 5.0
    promotion     VARCHAR(5),     -- Yes / No
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

INSERT INTO performance_reviews (emp_id, review_year, rating, promotion) VALUES
(101,2023,4.5,'No' ),(102,2023,4.8,'Yes'),(103,2023,3.9,'No' ),
(104,2023,3.5,'No' ),(105,2023,4.7,'No' ),(106,2023,4.1,'No' ),
(107,2023,3.8,'No' ),(108,2023,4.9,'Yes'),(109,2023,4.6,'Yes'),
(110,2023,3.2,'No' ),(111,2023,2.8,'No' ),(112,2023,4.0,'No' ),
(113,2023,4.3,'No' ),(114,2023,3.7,'No' ),(115,2023,2.5,'No' ),
(116,2023,4.7,'Yes'),(117,2023,3.6,'No' ),(118,2023,3.3,'No' ),
(119,2023,3.0,'No' ),(120,2023,4.4,'No' ),(121,2023,4.2,'No' ),
(122,2023,4.6,'Yes'),(123,2023,3.8,'No' ),(124,2023,3.4,'No' ),
(125,2023,2.9,'No' ),(126,2023,4.8,'No' ),(127,2023,4.1,'No' ),
(128,2023,3.6,'No' ),(129,2023,4.9,'No' ),(130,2023,3.1,'No' );
