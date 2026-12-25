#!/bin/bash
cd "$(dirname "$0")"; docker compose down -v >/dev/null 2>&1
for i in 1 2; do docker compose up -d db >/dev/null 2>&1; sleep 5
  docker compose run --rm snapshot 2>&1 | tail -1; docker compose down >/dev/null 2>&1; done
docker compose down -v >/dev/null 2>&1
