#!/bin/bash
# Workshop 08｜push 被拒絕（DOCKERHUB_USER 是你的帳號，已 docker login）
U=${DOCKERHUB_USER:?export DOCKERHUB_USER=你的帳號}
docker tag kev-snapshot:v1 kev-snapshot/$U:w08
docker push kev-snapshot/$U:w08 2>&1 | tail -1
docker rmi kev-snapshot/$U:w08 >/dev/null 2>&1
