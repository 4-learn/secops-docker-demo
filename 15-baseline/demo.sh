#!/bin/bash
# 15｜root vs 非 root；唯讀檔案系統；cap-drop；no-new-privileges
. "$(dirname "$0")/../lib.sh"
cp ../app/kev_snapshot.py ../app/requirements.txt .
docker build -q -t kev-snapshot:safe . >/dev/null
run "docker run --rm kev-snapshot:v1 id"
run "docker run --rm kev-snapshot:safe id"
run "docker run --rm kev-snapshot:safe | tail -1"
run "docker run --rm --user 10001 kev-snapshot:v1 | tail -1"
run "docker run --rm -v kevsafe:/data kev-snapshot:safe sh -c 'ls -ld /data'"
run "docker run --rm --read-only -v kevsafe:/data kev-snapshot:safe sh -c 'touch /app/x; python kev_snapshot.py | tail -1'"
run "docker run --rm kev-snapshot:v1 sh -c 'grep CapEff /proc/self/status'"
run "docker run --rm --cap-drop ALL kev-snapshot:v1 sh -c 'grep CapEff /proc/self/status; chown nobody /tmp'"
run "docker run --rm --cap-drop ALL --security-opt no-new-privileges --read-only --user 10001 -v kevsafe:/data kev-snapshot:safe | tail -2"
docker volume rm kevsafe >/dev/null; rm kev_snapshot.py requirements.txt
