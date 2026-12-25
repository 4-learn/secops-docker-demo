#!/bin/bash
cd "$(dirname "$0")"; docker build -q -t w05 . >/dev/null && docker run --rm w05 2>&1 | tail -3; docker rmi -f w05 >/dev/null
