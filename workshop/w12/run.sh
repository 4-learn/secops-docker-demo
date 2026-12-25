#!/bin/bash
cd "$(dirname "$0")"; docker compose up snapshot 2>&1 | grep -E 'unhealthy|is unhealthy|漏洞|dependency' | head -2
docker compose ps -a --format '{{.Service}}  {{.Status}}'; docker compose down >/dev/null 2>&1
