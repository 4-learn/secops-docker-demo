#!/bin/bash
# 05｜第一個 Dockerfile：把 kev_snapshot.py 包起來
. "$(dirname "$0")/../lib.sh"
run cat ../app/Dockerfile
run "docker build -t kev-snapshot:v1 ../app 2>&1 | grep -E '^#[0-9]+ \[|DONE|naming' | head -12"
run docker run --rm kev-snapshot:v1
run "docker images kev-snapshot --format '{{.Repository}}:{{.Tag}}  {{.Size}}'"
