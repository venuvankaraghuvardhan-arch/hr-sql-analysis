-- ============================================================
-- HR Employee Data Analysis — SQL Queries
-- Author: Data Science Project
-- ============================================================

USE hr_analytics;

-- ============================================================
-- SECTION 1: WORKFORCE OVERVIEW
-- ============================================================

-- Q1. Total headcount by department
SELECT
    d.dept_name,
    COUNT(e.emp_id)                                      AS total_employees,
    SUM(CASE WHEN e.gender = 'Male'   THEN 1 ELSE 0 END) AS male_count,
    SUM(CASE WHEN e.gender = 'Female' THEN 1 ELSE 0 END) AS female_count,
    ROUND(AVG(e.age), 1)                                 AS avg_age
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY total_employees DESC;

-- Q2. Employment status breakdown
SELECT
    employment_status,
    COUNT(*)                                       AS count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM employees
GROUP BY employment_status
ORDER BY count DESC;

-- Q3. Education level distribution
SELECT
    education,
    COUNT(*)   AS employee_count,
    ROUND(AVG(s.base_salary), 2) AS avg_salary
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY education
ORDER BY avg_salary DESC;

-- ============================================================
-- SECTION 2: SALARY ANALYSIS
-- ============================================================

-- Q4. Average, min and max salary by department
SELECT
    d.dept_name,
    ROUND(AVG(s.base_salary), 2)  AS avg_salary,
    MIN(s.base_salary)            AS min_salary,
    MAX(s.base_salary)            AS max_salary,
    ROUND(AVG(s.bonus), 2)        AS avg_bonus,
    ROUND(AVG(s.bonus / s.base_salary * 100), 1) AS bonus_pct
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s    ON e.emp_id  = s.emp_id
GROUP BY d.dept_name
ORDER BY avg_salary DESC;

-- Q5. Top 5 highest paid employees
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title,
    d.dept_name,
    s.base_salary,
    s.bonus,
    (s.base_salary + s.bonus) AS total_compensation
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s    ON e.emp_id  = s.emp_id
ORDER BY total_compensation DESC
LIMIT 5;

-- Q6. Gender pay gap analysis
SELECT
    e.gender,
    COUNT(*)                      AS employee_count,
    ROUND(AVG(s.base_salary), 2)  AS avg_salary,
    ROUND(MIN(s.base_salary), 2)  AS min_salary,
    ROUND(MAX(s.base_salary), 2)  AS max_salary
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
GROUP BY e.gender;

-- Q7. Salary vs Performance Rating correlation
SELECT
    CASE
        WHEN pr.rating >= 4.5 THEN 'Excellent (4.5-5.0)'
        WHEN pr.rating >= 4.0 THEN 'Good (4.0-4.4)'
        WHEN pr.rating >= 3.5 THEN 'Average (3.5-3.9)'
        ELSE 'Below Average (<3.5)'
    END AS performance_band,
    COUNT(*)                      AS employee_count,
    ROUND(AVG(s.base_salary), 2)  AS avg_salary,
    ROUND(AVG(s.bonus), 2)        AS avg_bonus
FROM employees e
JOIN salaries s           ON e.emp_id = s.emp_id
JOIN performance_reviews pr ON e.emp_id = pr.emp_id
GROUP BY performance_band
ORDER BY avg_salary DESC;

-- ============================================================
-- SECTION 3: ATTRITION ANALYSIS
-- ============================================================

-- Q8. Attrition rate by department
SELECT
    d.dept_name,
    COUNT(e.emp_id)  AS total_employees,
    SUM(CASE WHEN e.employment_status IN ('Resigned','Terminated') THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN e.employment_status IN ('Resigned','Terminated') THEN 1 ELSE 0 END)
        * 100.0 / COUNT(e.emp_id), 1
    ) AS attrition_rate_pct
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY attrition_rate_pct DESC;

-- Q9. Average tenure of active vs departed employees (in years)
SELECT
    employment_status,
    COUNT(*) AS count,
    ROUND(AVG(DATEDIFF(CURDATE(), hire_date) / 365.0), 1) AS avg_tenure_years
FROM employees
GROUP BY employment_status;

-- Q10. Attrition by age group
SELECT
    CASE
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END AS age_group,
    COUNT(*) AS total,
    SUM(CASE WHEN employment_status IN ('Resigned','Terminated') THEN 1 ELSE 0 END) AS attrition,
    ROUND(
        SUM(CASE WHEN employment_status IN ('Resigned','Terminated') THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 1
    ) AS attrition_pct
FROM employees
GROUP BY age_group
ORDER BY age_group;

-- ============================================================
-- SECTION 4: PERFORMANCE ANALYSIS
-- ============================================================

-- Q11. Average performance rating by department
SELECT
    d.dept_name,
    ROUND(AVG(pr.rating), 2) AS avg_rating,
    MAX(pr.rating)           AS top_rating,
    MIN(pr.rating)           AS lowest_rating,
    SUM(CASE WHEN pr.promotion = 'Yes' THEN 1 ELSE 0 END) AS promotions_given
FROM employees e
JOIN departments d       ON e.dept_id = d.dept_id
JOIN performance_reviews pr ON e.emp_id = pr.emp_id
GROUP BY d.dept_name
ORDER BY avg_rating DESC;

-- Q12. Employees eligible for promotion (rating >= 4.5, Active, tenure > 3 years)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title,
    d.dept_name,
    pr.rating,
    ROUND(DATEDIFF(CURDATE(), e.hire_date) / 365.0, 1) AS tenure_years,
    s.base_salary
FROM employees e
JOIN departments d       ON e.dept_id  = d.dept_id
JOIN performance_reviews pr ON e.emp_id = pr.emp_id
JOIN salaries s          ON e.emp_id   = s.emp_id
WHERE pr.rating >= 4.5
  AND e.employment_status = 'Active'
  AND DATEDIFF(CURDATE(), e.hire_date) > 1095
ORDER BY pr.rating DESC;

-- Q13. Low performers at risk (rating < 3.5)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    e.job_title,
    pr.rating,
    e.employment_status
FROM employees e
JOIN departments d       ON e.dept_id  = d.dept_id
JOIN performance_reviews pr ON e.emp_id = pr.emp_id
WHERE pr.rating < 3.5
ORDER BY pr.rating ASC;

-- ============================================================
-- SECTION 5: ADVANCED QUERIES
-- ============================================================

-- Q14. Department budget (total salary + bonus spend)
SELECT
    d.dept_name,
    COUNT(e.emp_id)                            AS headcount,
    SUM(s.base_salary)                         AS total_base_salary,
    SUM(s.bonus)                               AS total_bonus,
    SUM(s.base_salary + s.bonus)               AS total_compensation_budget,
    ROUND(AVG(s.base_salary + s.bonus), 2)     AS avg_total_comp
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s    ON e.emp_id  = s.emp_id
GROUP BY d.dept_name
ORDER BY total_compensation_budget DESC;

-- Q15. Employee ranking within each department by salary
SELECT
    d.dept_name,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title,
    s.base_salary,
    RANK() OVER (PARTITION BY d.dept_name ORDER BY s.base_salary DESC) AS salary_rank
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s    ON e.emp_id  = s.emp_id
ORDER BY d.dept_name, salary_rank;

-- Q16. Employees earning above department average (subquery)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    s.base_salary,
    ROUND(dept_avg.avg_sal, 2)             AS dept_avg_salary,
    ROUND(s.base_salary - dept_avg.avg_sal, 2) AS above_avg_by
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salaries s    ON e.emp_id  = s.emp_id
JOIN (
    SELECT e2.dept_id, AVG(s2.base_salary) AS avg_sal
    FROM employees e2
    JOIN salaries s2 ON e2.emp_id = s2.emp_id
    GROUP BY e2.dept_id
) dept_avg ON e.dept_id = dept_avg.dept_id
WHERE s.base_salary > dept_avg.avg_sal
ORDER BY above_avg_by DESC;

-- Q17. Full employee report — JOIN all 4 tables
SELECT
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.gender,
    e.age,
    e.education,
    d.dept_name,
    e.job_title,
    e.hire_date,
    ROUND(DATEDIFF(CURDATE(), e.hire_date)/365.0, 1) AS tenure_years,
    e.employment_status,
    s.base_salary,
    s.bonus,
    pr.rating AS performance_rating,
    pr.promotion
FROM employees e
JOIN departments d       ON e.dept_id  = d.dept_id
JOIN salaries s          ON e.emp_id   = s.emp_id
JOIN performance_reviews pr ON e.emp_id = pr.emp_id
ORDER BY d.dept_name, s.base_salary DESC;
