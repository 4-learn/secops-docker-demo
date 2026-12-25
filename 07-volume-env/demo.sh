#!/bin/bash
# 07｜資料留下來：volume；換設定不用重 build：環境變數
. "$(dirname "$0")/../lib.sh"
W=$(mktemp -d); cd "$W"
run docker run --name once kev-snapshot:v1
run "docker rm once >/dev/null; ls output 2>&1"
run docker run --rm -v "\$PWD/output:/app/output" kev-snapshot:v1
run "ls output"
run docker run --rm -v kevdata:/data -e OUTPUT_DIR=/data -e PLAYGROUND=https://4-learn.github.io/secops-crawler-playground/ kev-snapshot:v1
run "docker run --rm -v kevdata:/data alpine ls /data"
run docker volume rm kevdata
# 容器用 root 寫的檔案，主機上的你刪不掉（第 15 格會解決）
run "rm output/*"
docker run --rm -v "$W:/w" alpine rm -rf /w/output; cd /; rm -rf "$W"
