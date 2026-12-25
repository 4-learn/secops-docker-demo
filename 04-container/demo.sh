#!/bin/bash
# 04｜把爬蟲課的練習站跑在容器裡：-d、-p、logs、stop、rm
. "$(dirname "$0")/../lib.sh"
docker build -q -t secops-playground ../playground >/dev/null
run docker run -d --name pg -p 8800:8000 secops-playground
sleep 3
run "docker ps --filter name=pg --format '{{.Names}}  {{.Image}}  {{.Ports}}  {{.Status}}'"
run "curl -s localhost:8800/v1/api/vendors.json | head -c 120"
run 'docker logs pg 2>&1 | head -3'
run docker stop pg
run "docker ps -a --filter name=pg --format '{{.Names}}  {{.Status}}'"
run docker rm pg
