# 每支 demo.sh 共用：印出指令再執行，輸出就是簡報上的「實測」
# compose 的「Container xxx Starting／Started」進度訊息太多，簡報上濾掉
run() { echo "\$ $*"; eval "$@" 2>&1 | grep -vE '^ *(Container|Network|Volume) [^ ]+ +(Creat|Start|Stop|Remov|Running|Recreat)'; echo; }
cd "$(dirname "$0")"
