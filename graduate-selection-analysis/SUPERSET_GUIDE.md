# Building the dashboard in Apache Superset

Time: about 2 hours the first time. You need Docker Desktop installed and running.

## 1. Start the stack (10 minutes)

From this folder:

```bash
docker compose up -d
docker compose exec superset superset db upgrade
docker compose exec superset superset fab create-admin --username admin --firstname Bashir --lastname Saine --email admin@example.com --password admin
docker compose exec superset superset init
```

Open http://localhost:8088 and log in as `admin` / `admin`.

If Postgres started before you added the CSV, reset it: `docker compose down -v` then `docker compose up -d`.

## 2. Connect the database (5 minutes)

Settings > Database Connections > + Database > PostgreSQL. Use the SQLAlchemy URI option:

```
postgresql://talent:talent@db:5432/talent
```

Test the connection, then Connect. You should see the table `placement` and the view `candidates`.

## 3. Turn each query into a dataset (30 minutes)

For each query you want to chart:

1. SQL > SQL Lab. Pick the `talent` database.
2. Paste one query from `sql/02_analysis.sql` (one Q block at a time) and Run.
3. Save > Save dataset. Name it after the question, e.g. `q2_school_band`.

Do this for Q1, Q2, Q3, Q4, Q5, Q6, Q7 and Q10.

## 4. Build the charts (45 minutes)

| Chart | Dataset | Chart type | Settings |
|---|---|---|---|
| Placement rate | q1 | Big Number | Metric: MAX(placement_rate_pct). Subtitle: "215 MBA graduates" |
| School score vs placement | q2 | Bar Chart | X: ssc_band. Metric: MAX(placement_rate_pct). Sort by ssc_band |
| Degree score vs placement | q3 | Bar Chart | X: degree_band. Metric: MAX(placement_rate_pct) |
| Employability test vs placement | q4 | Bar Chart | X: etest_band. Metric: MAX(placement_rate_pct) |
| Placed vs not placed, every signal | q5 | Table | All columns |
| Work experience | q6 | Bar Chart | X: workex. Metric: MAX(placement_rate_pct) |
| Gender check | q7 | Table | All columns |
| Who a grades screen would cut | q10 | Table | All columns |

Use MAX because each dataset already has one row per group; MAX just returns that value.

Keep the three bar charts for school, degree and test on the same 0 to 100 y-axis (Customize > Y Axis Bounds). Side by side, the flat test bars against the steep grade bars are the whole story.

## 5. Assemble the dashboard (20 minutes)

Dashboards > + Dashboard. Title: **What predicts graduate placement?**

Layout, top to bottom:
1. Big number on the left, a Markdown box on the right with the three findings from `WRITEUP.md`.
2. The three score bars in one row.
3. Work experience bar, gender table, hidden-talent table in one row.
4. Placed vs not placed table across the full width.

## 6. Capture it for the application (10 minutes)

- Take a full-page screenshot of the dashboard and save it as `dashboard.png` in this folder.
- Push the folder to a public GitHub repo (`graduate-selection-analysis`) with the screenshot in the README.
- Link the repo in your Canonical written answers and in the CV's Additional Skills line.

## If something breaks

- `superset` container exits: check `docker compose logs superset`. A missing secret key is the usual cause.
- Port 8088 or 5432 busy: change the left number in `docker-compose.yml`, e.g. `"8089:8088"`.
- "Table not found": the load script only runs on a fresh volume. Run `docker compose down -v` and start again.
