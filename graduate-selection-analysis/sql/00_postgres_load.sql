-- 00_postgres_load.sql
-- Runs automatically when the Postgres container starts for the first time.
-- Loads the CSV into a table, then builds the analysis view.

CREATE TABLE placement (
    sl_no          INTEGER,
    gender         TEXT,
    ssc_p          NUMERIC,
    ssc_b          TEXT,
    hsc_p          NUMERIC,
    hsc_b          TEXT,
    hsc_s          TEXT,
    degree_p       NUMERIC,
    degree_t       TEXT,
    workex         TEXT,
    etest_p        NUMERIC,
    specialisation TEXT,
    mba_p          NUMERIC,
    status         TEXT,
    salary         NUMERIC
);

COPY placement FROM '/data/placement.csv' WITH (FORMAT csv, HEADER true, NULL '');

\i /sql/01_setup.sql
