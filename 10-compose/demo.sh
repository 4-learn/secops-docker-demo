#!/bin/bash
# 10｜Compose：把第 9 格的三行 docker 指令寫成一個檔案
. "$(dirname "$0")/../lib.sh"
run "docker compose build -q && docker compose up -d playground"
sleep 3
run "docker compose ps --format '{{.Service}}  {{.Status}}'"
run docker compose run --rm snapshot
run "docker compose logs playground | tail -2"
run docker compose down
docker run --rm -v "$PWD:/w" alpine rm -rf /w/output
