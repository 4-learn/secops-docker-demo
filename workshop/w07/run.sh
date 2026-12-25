#!/bin/bash
# Workshop 07｜想把快照存在主機的 ./snapshots，跑完卻是空的
cd "$(dirname "$0")"; mkdir -p snapshots
docker run --rm -v "$PWD/snapshots:/data" kev-snapshot:v1 | tail -1
echo "主機上的 snapshots/：$(ls snapshots | wc -l) 個檔案"
docker run --rm -v "$PWD:/w" alpine rm -rf /w/snapshots
