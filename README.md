# Graduate Selection Analysis

What predicts whether a graduate gets hired? A SQL and Superset analysis of 215 MBA graduates from one campus placement cycle.

**Read the findings:** [WRITEUP.md](WRITEUP.md)

![Dashboard](dashboard.jpg)

## Headline results

| Signal | AUC alone | Still predicts when combined with the others? |
|---|---|---|
| School grade (Class 10) | 0.87 | Yes, strongest |
| Undergraduate degree | 0.81 | Yes |
| Higher secondary (Class 12) | 0.79 | Yes |
| Work experience | 0.64 | Yes, strongly |
| Employability test | 0.57 | No |
| MBA grade | 0.54 | No |

The caveat is the main point: grades likely predict placement partly because recruiters screened on them. Only post-hire performance data can show whether a signal predicts job success.

## What's in here

| Path | What it does |
|---|---|
| `data/placement.csv` | Raw data (Kaggle "Campus Recruitment") |
| `sql/01_setup.sql` | Builds the clean `candidates` view |
| `sql/02_analysis.sql` | Ten questions, one query each. Runs on PostgreSQL, SQLite and Superset SQL Lab |
| `sql/00_postgres_load.sql` | Loads the CSV into Postgres on first start |
| `run_sql.py` | Runs every query against SQLite, no setup needed |
| `model.py` | AUC per signal, logistic regression, adverse impact ratio |
| `docker-compose.yml` | Postgres and Apache Superset, local |
| `start-dashboard.command` | macOS: double-click to start Postgres and Superset |
| `SUPERSET_GUIDE.md` | Step-by-step dashboard build |

## Run it

Quick check, no Docker:

```bash
python run_sql.py
pip install pandas scikit-learn statsmodels && python model.py
```

Full dashboard: see [SUPERSET_GUIDE.md](SUPERSET_GUIDE.md).
