#!/bin/bash
# Double-click: diagnoses the Superset database connection, installs the Postgres driver, restarts Superset.
export PATH="/usr/local/bin:/opt/homebrew/bin:/Applications/Docker.app/Contents/Resources/bin:$PATH"
cd "$(dirname "$0")"
mkdir -p logs

echo "== Saving status and logs for Claude to read =="
docker compose ps -a > logs/status.txt 2>&1
docker compose logs --tail 80 db > logs/db.txt 2>&1
docker compose logs --tail 120 superset > logs/superset-before.txt 2>&1

echo "== Installing the Postgres driver inside Superset =="
docker compose exec -T -u root superset sh -c '
PY=$(command -v python)
echo "python: $PY"
( command -v uv >/dev/null && uv pip install --python "$PY" psycopg2-binary ) ||
( "$PY" -m pip install psycopg2-binary ) ||
( "$PY" -m ensurepip && "$PY" -m pip install psycopg2-binary )
"$PY" -c "import psycopg2; print(\"DRIVER OK\", psycopg2.__version__)"
' > logs/driver.txt 2>&1
cat logs/driver.txt

echo "== Restarting Superset =="
docker compose restart superset
sleep 20
docker compose exec -T superset python -c "import psycopg2; print('driver after restart OK')" >> logs/driver.txt 2>&1
docker compose exec -T db psql -U talent -d talent -c "SELECT COUNT(*) AS candidates, SUM(placed) AS placed FROM candidates;" > logs/data-check.txt 2>&1
cat logs/data-check.txt
echo ""
echo "Done. Go back to Claude and say 'fixed script ran'."
read -p "Press Enter to close."
