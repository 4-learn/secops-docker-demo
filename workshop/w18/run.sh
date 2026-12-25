#!/bin/bash
cd "$(dirname "$0")"; docker compose build -q >/dev/null 2>&1
docker compose run --rm --entrypoint python agent -c "import urllib.request as u; print('外網', u.urlopen('http://example.com', timeout=5).status)" 2>&1 | tail -1
docker compose run --rm --entrypoint python agent -c "import urllib.request as u; print('練習站', u.urlopen('http://playground:8000/robots.txt', timeout=5).status)" 2>&1 | tail -1
docker compose down >/dev/null 2>&1
