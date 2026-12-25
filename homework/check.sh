#!/bin/bash
# 作業對答案：bash homework/check.sh   （三項各自 ✓／✗，互不影響）
cd "$(dirname "$0")/kev-stack"
ok=0
docker compose down -v >/dev/null 2>&1
docker compose build -q >/dev/null 2>&1 || { echo "✗ build 失敗：docker compose build 看錯誤"; exit 1; }

# 任務 1：大小、非 root、寫得進 /data
# 用 docker images 顯示的大小（和你在終端機看到的一樣）
human=$(docker images kev-stack:hw --format '{{.Size}}')
mb=$(python3 -c "s='$human'; u={'kB':1e-3,'MB':1,'GB':1e3}; print(int(float(s[:-2])*u[s[-2:]]))")
uid=$(docker run --rm --entrypoint id kev-stack:hw -u 2>/dev/null)
wrote=$(docker run --rm -e DATABASE_URL= kev-stack:hw 2>&1 | grep -c '寫入 /data/')
if [ $mb -lt 300 ] && [ "$uid" != 0 ] && [ "$wrote" = 1 ]; then echo "✓ 任務 1：${mb} MB、uid ${uid}、寫得進 /data"; ok=$((ok+1))
else echo "✗ 任務 1：${mb} MB（要 < 300）、uid ${uid}（不能是 0）、寫入 /data：$([ "$wrote" = 1 ] && echo 成功 || echo 失敗)"; fi

# 任務 2：兩次 up，第二次要是 2 次快照
a=$(docker compose up --exit-code-from snapshot snapshot 2>&1 | grep -oE '共有 [0-9]+ 次快照'); docker compose down >/dev/null 2>&1
b=$(docker compose up --exit-code-from snapshot snapshot 2>&1 | grep -oE '共有 [0-9]+ 次快照'); docker compose down >/dev/null 2>&1
hc=$(docker compose config 2>/dev/null | grep -c 'pg_isready')
if [ "$a" = "共有 1 次快照" ] && [ "$b" = "共有 2 次快照" ] && [ "$hc" -ge 1 ]; then echo "✓ 任務 2：$a → $b，db 有 healthcheck"; ok=$((ok+1))
else echo "✗ 任務 2：第一次「${a:-失敗}」、第二次「${b:-失敗}」（要 1 → 2），pg_isready healthcheck：$([ "$hc" -ge 1 ] && echo 有 || echo 沒有)"; fi
docker compose down -v >/dev/null 2>&1

# 任務 3：Trivy ＋ KEV
[ -f /tmp/kev.json ] || curl -s -o /tmp/kev.json https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v trivy-cache:/root/.cache aquasec/trivy:0.58.2 image -q --scanners vuln --format json kev-stack:hw > /tmp/hw-scan.json 2>/dev/null
r=$(python3 kev_match.py /tmp/hw-scan.json /tmp/kev.json)
n=$(echo "$r" | grep -oE '已遭利用）：[0-9]+' | grep -oE '[0-9]+$')
if [ "$n" = 0 ]; then echo "✓ 任務 3：$(echo "$r" | head -1 | sed 's/^ *//')，KEV 0 個"; ok=$((ok+1))
else echo "✗ 任務 3：KEV 已遭利用的 CVE 還有 ${n:-?} 個"; echo "$r" | tail -n +3; fi

echo; echo "$ok / 3 通過"; [ $ok = 3 ]
