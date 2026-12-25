#!/bin/bash
cd "$(dirname "$0")"
r=$(docker compose run --rm --entrypoint sh snapshot 2>/dev/null -c 'test -S /var/run/docker.sock && echo 有 docker.sock || echo 沒有 docker.sock')
echo "容器裡：$r"; docker compose run --rm snapshot 2>/dev/null | tail -1
docker run --rm -v "$PWD:/w" alpine rm -rf /w/output; docker compose down >/dev/null 2>&1
