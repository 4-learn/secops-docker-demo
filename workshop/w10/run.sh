#!/bin/bash
cd "$(dirname "$0")"; docker compose up -d pg >/dev/null 2>&1; sleep 3
docker compose run --rm snapshot 2>&1 | tail -1; docker compose down >/dev/null 2>&1
