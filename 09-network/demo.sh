#!/bin/bash
# 09｜容器之間怎麼連：自己建的 network，用名字找到對方
. "$(dirname "$0")/../lib.sh"
docker network create lab >/dev/null
docker run -d --name playground --network lab secops-playground >/dev/null; sleep 3
run docker run --rm -e PLAYGROUND=http://localhost:8000/ kev-snapshot:v1
run docker run --rm --network lab -e PLAYGROUND=http://localhost:8000/ kev-snapshot:v1
run docker run --rm --network lab -e PLAYGROUND=http://playground:8000/ kev-snapshot:v1
run "docker network inspect lab --format '{{range .Containers}}{{.Name}} {{.IPv4Address}}{{println}}{{end}}'"
docker rm -f playground >/dev/null; docker network rm lab >/dev/null
