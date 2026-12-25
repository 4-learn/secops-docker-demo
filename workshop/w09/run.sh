#!/bin/bash
# Workshop 09｜兩個容器在同一個 network，還是連不到
docker network create w09 >/dev/null
docker run -d --rm --name w09-pg --network w09 secops-playground >/dev/null; sleep 3
docker run --rm --network w09 -e PLAYGROUND=http://127.0.0.1:8000/ kev-snapshot:v1 2>&1 | tail -1
docker stop w09-pg >/dev/null; docker network rm w09 >/dev/null
