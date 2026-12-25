#!/bin/bash
# 11｜Compose＋PostgreSQL；named volume 讓資料活過 down
. "$(dirname "$0")/../lib.sh"
docker compose build -q
run "docker compose up -d playground db"
sleep 6
run docker compose run --rm snapshot
run docker compose run --rm snapshot
run "docker compose exec -T db psql -U kev -c 'SELECT vendor, vuln_count FROM snapshots ORDER BY taken_at DESC, vuln_count DESC LIMIT 3'"
run docker compose down
run "docker compose up -d db && sleep 4 && docker compose exec -T db psql -U kev -c 'SELECT count(DISTINCT taken_at) AS 快照次數 FROM snapshots'"
run docker compose down -v
