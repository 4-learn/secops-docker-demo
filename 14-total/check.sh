#!/bin/bash
# 第 14 格驗收：跑兩次，快照次數要從 1 變 2
cd "$(dirname "$0")"
ok=0
docker compose down -v >/dev/null 2>&1
a=$(docker compose up --exit-code-from snapshot snapshot 2>&1 | grep -oE '共有 [0-9]+ 次快照')
[ "$a" = "共有 1 次快照" ] && { echo "✓ 第一次 up：$a"; ok=$((ok+1)); } || echo "✗ 第一次 up 應該是「共有 1 次快照」，結果：${a:-沒有輸出}"
docker compose down >/dev/null 2>&1
b=$(docker compose up --exit-code-from snapshot snapshot 2>&1 | grep -oE '共有 [0-9]+ 次快照')
[ "$b" = "共有 2 次快照" ] && { echo "✓ down 再 up：$b（資料留下來了）"; ok=$((ok+1)); } || echo "✗ down 再 up 應該是「共有 2 次快照」，結果：${b:-沒有輸出}"
s=$(docker compose ps -a --format '{{.Service}} {{.Status}}' | grep -cE '(playground|db) .*healthy')
[ "$s" = 2 ] && { echo "✓ playground、db 都有 healthcheck 且 healthy"; ok=$((ok+1)); } || echo "✗ playground、db 要有 healthcheck（目前 healthy 的有 $s 個）"
docker compose down -v >/dev/null 2>&1
echo "$ok / 3 通過"; [ $ok = 3 ]
