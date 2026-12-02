-- STEP 1: Create a clean named view over your imported table.
DROP VIEW IF EXISTS hr_analytics_clean;

CREATE VIEW hr_analytics_clean AS
SELECT
    CAST(c1 AS INTEGER) AS employee_id,
    c2 AS full_name,
    c3 AS gender,
    CAST(c4 AS INTEGER) AS age,
    c5 AS date_of_birth,
    c6 AS marital_status,
    c7 AS education_level,
    c8 AS domicile_city,
    c9 AS domicile_province,
    c10 AS hire_date,
    c11 AS employment_status,
    CAST(c12 AS INTEGER) AS department_id,
    CAST(c13 AS INTEGER) AS job_id,
    CAST(c14 AS INTEGER) AS manager_id,
    c15 AS work_location,
    c16 AS employee_type,
    CAST(c17 AS INTEGER) AS base_salary,
    CAST(c18 AS INTEGER) AS allowance,
    CAST(c19 AS INTEGER) AS bonus,
    CAST(c20 AS INTEGER) AS overtime_pay,
    CAST(c21 AS INTEGER) AS total_income,
    c22 AS salary_grade,
    CAST(c23 AS INTEGER) AS review_year,
    CAST(c24 AS REAL) AS kpi_score,
    CAST(c25 AS REAL) AS productivity_score,
    CAST(c26 AS REAL) AS attendance_score,
    CAST(c27 AS REAL) AS leadership_score,
    CAST(c28 AS REAL) AS teamwork_score,
    CAST(c29 AS REAL) AS final_performance_score,
    c30 AS performance_category,
    CAST(c31 AS INTEGER) AS training_count,
    CAST(c32 AS REAL) AS avg_training_score,
    CAST(c33 AS INTEGER) AS training_categories,
    CAST(c34 AS INTEGER) AS certified_count,
    CAST(c35 AS REAL) AS avg_attendance_rate,
    CAST(c36 AS INTEGER) AS total_working_days,
    CAST(c37 AS INTEGER) AS total_present_days,
    CAST(c38 AS INTEGER) AS total_absent_days,
    CAST(c39 AS INTEGER) AS total_late_days,
    CAST(c40 AS REAL) AS total_leave_days
FROM "HR_Analytics_Consolidated";


-- STEP 2: Confirm the view columns and loaded records.
PRAGMA table_info(hr_analytics_clean);

SELECT COUNT(*) AS records_loaded
FROM hr_analytics_clean;

SELECT *
FROM hr_analytics_clean
LIMIT 5;


-- ============================================================
-- TOPIC 1: SELECT, DISTINCT AND ALIASES
-- ============================================================

-- QUESTION 1: Show the full employee dataset
SELECT *
FROM hr_analytics_clean;

-- QUESTION 2: Show employee ID, name and department
SELECT employee_id, full_name, department_id
FROM hr_analytics_clean;

-- QUESTION 3: Which employment statuses are present?
SELECT DISTINCT employment_status
FROM hr_analytics_clean;

-- QUESTION 4: Which employee types are present?
SELECT DISTINCT employee_type
FROM hr_analytics_clean;

-- QUESTION 5: Which performance categories are present?
SELECT DISTINCT performance_category
FROM hr_analytics_clean;
SELECT employee_id, full_name, final_performance_score
FROM hr_analytics_clean
WHERE final_performance_score >= 80;

-- QUESTION 11: Find employees whose average attendance rate is below 90
SELECT employee_id, full_name, avg_attendance_rate
FROM hr_analytics_clean
WHERE avg_attendance_rate < 90;


-- ============================================================
-- TOPIC 3: USING AND, OR AND NOT
-- ============================================================

-- QUESTION 12: Employees with attendance below 90
-- and more than 5 absent days
SELECT
    employee_id,
    full_name,
    avg_attendance_rate,
    total_absent_days
FROM hr_analytics_clean
WHERE avg_attendance_rate < 90
  AND total_absent_days > 5;

-- Employees who are Permanent or Contract
SELECT employee_id, full_name, employee_type
FROM hr_analytics_clean
WHERE employee_type = 'Permanent'
   OR employee_type = 'Contract';

-- Employees who are not Permanent
SELECT employee_id, full_name, employee_type
FROM hr_analytics_clean
WHERE NOT employee_type = 'Permanent';

-- Employees who have resigned and scored below 70
SELECT
    employee_id,
    full_name,
    employment_status,
    final_performance_score
FROM hr_analytics_clean
WHERE employment_status = 'Resigned'
  AND final_performance_score < 70;


-- ============================================================
-- TOPIC 4: BETWEEN, IN AND NOT IN OPERATORS
-- ============================================================

-- QUESTION 13: Employees with performance scores between 70 and 85
SELECT
    employee_id,
    full_name,
    final_performance_score
FROM hr_analytics_clean
WHERE final_performance_score BETWEEN 70 AND 85;

-- QUESTION 14: Employees in selected performance categories
SELECT
    employee_id,
    full_name,
    performance_category
FROM hr_analytics_clean
WHERE performance_category IN (
    'Meets',
    'Exceeds',
    'Outstanding'
);

-- Employees outside the Meets and Exceeds categories
SELECT
    employee_id,
    full_name,
    performance_category
FROM hr_analytics_clean
WHERE performance_category NOT IN ('Meets', 'Exceeds');

-- Employees with attendance rates between 85 and 95
SELECT
    employee_id,
    full_name,
    avg_attendance_rate
FROM hr_analytics_clean
WHERE avg_attendance_rate BETWEEN 85 AND 95;

-- Employees from selected employee types
SELECT
    employee_id,
    full_name,
    employee_type
FROM hr_analytics_clean
WHERE employee_type IN ('Permanent', 'Contract');

-- Employees excluding selected employee types
SELECT
    employee_id,
    full_name,
    employee_type
FROM hr_analytics_clean
WHERE employee_type NOT IN ('Permanent', 'Contract');

-- Employees in selected salary grades
SELECT
    employee_id,
    full_name,
    salary_grade
FROM hr_analytics_clean
WHERE salary_grade IN ('G2', 'G3', 'G5', 'G6');

-- Employees excluding selected work locations
SELECT
    employee_id,
    full_name,
    work_location
FROM hr_analytics_clean
WHERE work_location NOT IN ('Jakarta HQ', 'Bandung Office');




