#!/bin/bash
# 12｜沒等 db 就連 → 失敗；有 healthcheck → 等到好了才跑
. "$(dirname "$0")/../lib.sh"
docker compose -f compose.nowait.yaml build -q
run "docker compose -f compose.nowait.yaml up --abort-on-container-exit --exit-code-from snapshot 2>&1 | grep -E 'snapshot-1 +\\| .*(Error|refused|快照)|exited' | head -4"
docker compose -f compose.nowait.yaml down -v >/dev/null 2>&1
docker compose build -q
run "docker compose up -d snapshot 2>&1 | grep -E 'Waiting|Healthy' | tail -3"
run "docker compose ps -a --format '{{.Service}}  {{.Status}}'"
sleep 4
run "docker compose logs --no-log-prefix snapshot | tail -4"
run "docker compose exec -T playground python -c \"import os,signal; os.kill(1, signal.SIGINT)\"; sleep 4; docker compose ps -a playground --format '{{.Service}}  {{.Status}}'; docker inspect -f '重啟次數 {{.RestartCount}}' \$(docker compose ps -aq playground)"
run "docker compose down -v"
