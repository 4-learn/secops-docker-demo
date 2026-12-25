#!/bin/bash
cd "$(dirname "$0")"; docker build -q -t w06 . >/dev/null
echo "# 改了一行 $(date +%s%N)" >> kev_snapshot.py
log=$(docker build --progress=plain -t w06 . 2>&1)
if echo "$log" | grep -A1 "RUN pip install" | grep -q CACHED; then echo "改一行程式後：pip install 用快取（沒有重裝）"; else echo "改一行程式後：pip install 整個重跑"; fi
sed -i '$ d' kev_snapshot.py; docker rmi -f w06 >/dev/null
