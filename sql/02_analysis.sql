-- 02_analysis.sql
-- Each query answers one question. Run in order; each block is separated by a "-- Q" header.
-- Works in SQLite, PostgreSQL and Superset SQL Lab (ROUND/CASE/AVG only).

-- Q1. Funnel: how many candidates, how many placed, overall placement rate?
SELECT COUNT(*)                         AS candidates,
       SUM(placed)                      AS placed,
       ROUND(100.0 * AVG(placed), 1)    AS placement_rate_pct
FROM candidates;

-- Q2. Do school grades predict placement? Placement rate by secondary school (Class 10) score band.
SELECT CASE WHEN ssc_p < 60 THEN '1. under 60'
            WHEN ssc_p < 70 THEN '2. 60-69'
            WHEN ssc_p < 80 THEN '3. 70-79'
            ELSE '4. 80+' END             AS ssc_band,
       COUNT(*)                           AS candidates,
       ROUND(100.0 * AVG(placed), 1)      AS placement_rate_pct
FROM candidates GROUP BY ssc_band ORDER BY ssc_band;

-- Q3. Same question for the undergraduate degree score.
SELECT CASE WHEN degree_p < 60 THEN '1. under 60'
            WHEN degree_p < 70 THEN '2. 60-69'
            WHEN degree_p < 80 THEN '3. 70-79'
            ELSE '4. 80+' END             AS degree_band,
       COUNT(*)                           AS candidates,
       ROUND(100.0 * AVG(placed), 1)      AS placement_rate_pct
FROM candidates GROUP BY degree_band ORDER BY degree_band;

-- Q4. Does the employability test predict placement? (The college's own assessment.)
SELECT CASE WHEN etest_p < 60 THEN '1. under 60'
            WHEN etest_p < 70 THEN '2. 60-69'
            WHEN etest_p < 80 THEN '3. 70-79'
            WHEN etest_p < 90 THEN '4. 80-89'
            ELSE '5. 90+' END             AS etest_band,
       COUNT(*)                           AS candidates,
       ROUND(100.0 * AVG(placed), 1)      AS placement_rate_pct
FROM candidates GROUP BY etest_band ORDER BY etest_band;

-- Q5. Placed vs not placed: average score on every signal, side by side.
SELECT CASE placed WHEN 1 THEN 'Placed' ELSE 'Not placed' END AS outcome,
       COUNT(*)                     AS candidates,
       ROUND(AVG(ssc_p), 1)         AS avg_school,
       ROUND(AVG(hsc_p), 1)         AS avg_higher_sec,
       ROUND(AVG(degree_p), 1)      AS avg_degree,
       ROUND(AVG(etest_p), 1)       AS avg_emp_test,
       ROUND(AVG(mba_p), 1)         AS avg_mba
FROM candidates GROUP BY placed ORDER BY placed DESC;

-- Q6. Work experience: placement rate with and without it.
SELECT workex, COUNT(*) AS candidates,
       ROUND(100.0 * AVG(placed), 1) AS placement_rate_pct
FROM candidates GROUP BY workex;

-- Q7. Fairness check: placement rate and pay by gender.
SELECT gender, COUNT(*) AS candidates,
       ROUND(100.0 * AVG(placed), 1)                 AS placement_rate_pct,
       ROUND(AVG(CASE WHEN placed = 1 THEN salary END)) AS avg_salary_if_placed
FROM candidates GROUP BY gender;

-- Q8. Specialisation and degree field.
SELECT specialisation, degree_field, COUNT(*) AS candidates,
       ROUND(100.0 * AVG(placed), 1) AS placement_rate_pct
FROM candidates GROUP BY specialisation, degree_field
HAVING COUNT(*) >= 5 ORDER BY placement_rate_pct DESC;

-- Q9. Among placed candidates, do grades predict salary? (Salary as a rough proxy for offer quality.)
SELECT CASE WHEN academic_avg < 65 THEN '1. under 65'
            WHEN academic_avg < 75 THEN '2. 65-74'
            ELSE '3. 75+' END          AS academic_band,
       COUNT(*)                         AS placed,
       ROUND(AVG(salary))               AS avg_salary,
       MIN(salary)                      AS min_salary,
       MAX(salary)                      AS max_salary
FROM candidates WHERE placed = 1
GROUP BY academic_band ORDER BY academic_band;

-- Q10. The "hidden talent" check: candidates a grades-first screen (school score under 60) would cut.
-- How many of them scored 80+ on the employability test, and how many were still placed?
SELECT CASE WHEN ssc_p < 60 THEN 'School under 60' ELSE 'School 60+' END AS school_screen,
       CASE WHEN etest_p >= 80 THEN 'Test 80+' ELSE 'Test under 80' END AS test_band,
       COUNT(*)                         AS candidates,
       SUM(placed)                      AS placed,
       ROUND(100.0 * AVG(placed), 1)    AS placement_rate_pct
FROM candidates GROUP BY school_screen, test_band ORDER BY school_screen, test_band;
