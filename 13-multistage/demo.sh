#!/bin/bash
# 13｜同一支程式，三種 Dockerfile 的大小
. "$(dirname "$0")/../lib.sh"
cp ../app/kev_snapshot.py ../app/requirements.txt .
docker build -q -f Dockerfile.full -t kev-snapshot:full . >/dev/null
docker build -q -f Dockerfile -t kev-snapshot:multi . >/dev/null
run "docker images kev-snapshot --format 'table {{.Tag}}\t{{.Size}}'"
run "docker run --rm kev-snapshot:multi | head -2"
run "docker run --rm kev-snapshot:multi sh -c 'which pip gcc; ls /venv/bin | head -3'"
run "docker run --rm kev-snapshot:full sh -c 'which gcc git'"
rm kev_snapshot.py requirements.txt
