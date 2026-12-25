#!/bin/bash
cd "$(dirname "$0")"; docker build -q -t w13 . >/dev/null && docker run --rm w13 2>&1 | tail -2
docker images w13 --format '大小 {{.Size}}'; docker rmi -f w13 >/dev/null
