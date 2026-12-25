#!/bin/bash
cd "$(dirname "$0")"
want="1 能
2 不能
3 能
4 不能
5 能
6 能"
ok=0; i=0
while read -r n a _; do i=$((i+1)); w=$(echo "$want" | sed -n "${n}p" | cut -d' ' -f2)
  if [ "$a" = "$w" ]; then ok=$((ok+1)); else echo "✗ 第 $n 題"; fi; done < answer.txt
echo "$ok / 6 答對"
