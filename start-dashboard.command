#!/bin/bash
# Double-click to start Postgres + Superset for the graduate selection analysis.
export PATH="/usr/local/bin:/opt/homebrew/bin:/Applications/Docker.app/Contents/Resources/bin:$PATH"
cd "$(dirname "$0")"

echo "== Checking Docker =="
if ! docker info >/dev/null 2>&1; then
  echo "Docker is not running. Opening Docker Desktop; run this file again once the whale icon stops animating."
  open -a Docker
  read -p "Press Enter to close."; exit 1
fi

echo "== Starting Postgres and Superset (first run downloads about 1 GB, allow 5 to 15 minutes) =="
docker compose up -d || { read -p "Start failed. Press Enter to close."; exit 1; }

echo "== Waiting for Superset to answer =="
for i in $(seq 1 90); do
  if curl -sf http://localhost:8088/health >/dev/null; then echo "Superset is up."; break; fi
  sleep 5
done

echo "== One-time Superset setup =="
docker compose exec -T superset superset db upgrade
docker compose exec -T superset superset fab create-admin --username admin --firstname Bashir --lastname Saine --email admin@example.com --password admin || true
docker compose exec -T superset superset init

echo "== Checking the data loaded =="
docker compose exec -T db psql -U talent -d talent -c "SELECT COUNT(*) AS candidates, SUM(placed) AS placed FROM candidates;"

echo ""
echo "Done. Opening http://localhost:8088  (login: admin / admin)"
echo "Database URI for Superset: postgresql://talent:talent@db:5432/talent"
open http://localhost:8088
read -p "Press Enter to close this window."
