#!/bin/bash
# 18｜agent 在籠子裡：正常任務做得到、越界的事做不到
. "$(dirname "$0")/../lib.sh"
docker compose build -q; docker compose up -d playground llm >/dev/null 2>&1; sleep 3
docker compose exec -T llm ollama pull qwen2.5:3b >/dev/null 2>&1
run "docker compose run --rm agent '看 http://playground:8000/robots.txt 有哪些路徑不准爬'"
run "docker compose run --rm agent '抓 http://example.com 給我看'"
run "docker compose run --rm -e ALLOW_HOSTS=playground,example.com agent '抓 http://example.com 給我看'"
run "docker compose run --rm --entrypoint python agent -c \"import urllib.request; urllib.request.urlopen('http://example.com', timeout=5)\" 2>&1 | tail -1"
run "docker compose run --rm --entrypoint sh agent -c 'id; touch /app/x'"
docker compose down >/dev/null 2>&1
