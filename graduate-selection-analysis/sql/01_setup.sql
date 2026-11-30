-- 01_setup.sql
-- Creates a clean analysis view over the raw placement table.
-- Raw table `placement` is loaded from data/placement.csv (215 MBA graduates, one cohort).
-- Column guide:
--   ssc_p    secondary school (Class 10) score, %
--   hsc_p    higher secondary (Class 12) score, %
--   degree_p undergraduate degree score, %
--   etest_p  employability test score, % (set by the college's placement cell)
--   mba_p    MBA score, %
--   workex   prior work experience (Yes/No)
--   status   Placed / Not Placed

DROP VIEW IF EXISTS candidates;
CREATE VIEW candidates AS
SELECT
    sl_no                                   AS candidate_id,
    gender,
    ssc_p, hsc_p, degree_p, etest_p, mba_p,
    degree_t                                AS degree_field,
    specialisation,
    workex,
    CASE WHEN status = 'Placed' THEN 1 ELSE 0 END AS placed,
    salary,
    -- average of the three pre-MBA academic records (school, A-level equivalent, degree)
    ROUND((ssc_p + hsc_p + degree_p) / 3.0, 2) AS academic_avg
FROM placement;
