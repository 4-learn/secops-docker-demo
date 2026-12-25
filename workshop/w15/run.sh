#!/bin/bash
cd "$(dirname "$0")"; docker build -q -t w15 . >/dev/null && docker run --rm w15 2>&1 | tail -1
docker run --rm w15 id; docker rmi -f w15 >/dev/null
