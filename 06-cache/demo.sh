#!/bin/bash
# 06｜build 快取：指令順序決定改一行程式要等多久
. "$(dirname "$0")/../lib.sh"
W=$(mktemp -d); cp ../app/kev_snapshot.py ../app/requirements.txt ../app/Dockerfile "$W"/; cp Dockerfile.bad "$W"/
t() { local s=$(date +%s.%N); docker build --no-cache=$1 -q -f "$W/$2" -t cache-test "$W" >/dev/null 2>&1; python3 -c "print(f'{$(date +%s.%N)-$s:.1f} 秒')"; }
echo "第一次 build（沒有快取）：好順序 $(t true Dockerfile)，壞順序 $(t true Dockerfile.bad)"
echo "# 改一行程式" >> "$W/kev_snapshot.py"
echo "改一行程式後：好順序 $(t false Dockerfile)"
echo "# 再改一行" >> "$W/kev_snapshot.py"
echo "改一行程式後：壞順序 $(t false Dockerfile.bad)"
echo
echo "# 改一行後，好順序的 build 紀錄："
echo "# x" >> "$W/kev_snapshot.py"
docker build -f "$W/Dockerfile" -t cache-test "$W" 2>&1 | grep -E '^#[0-9]+ \[[0-9]/[0-9]\]|CACHED' | sed 's/^#[0-9]* //' | head -8
echo
mkdir -p "$W/output"; dd if=/dev/zero of="$W/output/big.bin" bs=1M count=200 status=none
echo "# 資料夾裡有 200 MB 的舊輸出，用 COPY . . 的 Dockerfile："
docker build -q -f "$W/Dockerfile.bad" -t ignore-test:no "$W" >/dev/null 2>&1
cp ../app/.dockerignore "$W"/
docker build -q -f "$W/Dockerfile.bad" -t ignore-test:yes "$W" >/dev/null 2>&1
docker images ignore-test --format '{{.Tag}}	{{.Size}}' | sed 's/^no/沒有 .dockerignore/; s/^yes/有 .dockerignore  /'
docker rmi -f cache-test ignore-test:no ignore-test:yes >/dev/null 2>&1; rm -rf "$W"
