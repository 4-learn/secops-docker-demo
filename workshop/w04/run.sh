#!/bin/bash
# Workshop 04｜把練習站開在主機的 8801，用 curl 連
docker build -q -t secops-playground ../../playground >/dev/null
docker run -d --rm --name w04 -p 8000:8801 secops-playground >/dev/null
sleep 3
curl -s -m 3 localhost:8801/robots.txt | head -3 || true
curl -s -m 3 -o /dev/null -w "HTTP %{http_code}\n" localhost:8801/robots.txt
docker stop w04 >/dev/null
