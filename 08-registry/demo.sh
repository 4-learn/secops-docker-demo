#!/bin/bash
# 08｜推到 Docker Hub：tag 要帶帳號名稱。DOCKERHUB_USER=你的帳號（先 docker login）
. "$(dirname "$0")/../lib.sh"
U=${DOCKERHUB_USER:?先 export DOCKERHUB_USER=你的帳號}
run "docker push kev-snapshot:v1 2>&1 | tail -1"
run docker tag kev-snapshot:v1 $U/kev-snapshot:v1
run docker tag kev-snapshot:v1 $U/kev-snapshot:2026-12-25
run "docker images --format '{{.Repository}}:{{.Tag}}  {{.ID}}' | grep kev-snapshot"
run "docker push $U/kev-snapshot:v1 2>&1 | tail -3"
run "docker rmi $U/kev-snapshot:v1 $U/kev-snapshot:2026-12-25 >/dev/null; docker pull -q $U/kev-snapshot:v1"
run docker run --rm $U/kev-snapshot:v1
