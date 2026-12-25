#!/bin/bash
# 03｜Image：tag、分層、digest
. "$(dirname "$0")/../lib.sh"
run docker pull -q python:3.12-slim
run "docker images python --format 'table {{.Repository}}:{{.Tag}}\t{{.Size}}'"
run "docker history python:3.12-slim --format '{{.Size}}\t{{.CreatedBy}}' | cut -c1-90 | head -8"
run "docker image inspect python:3.12-slim --format '{{index .RepoDigests 0}}'"
run "docker image inspect python:3.12-slim --format '{{len .RootFS.Layers}} 層'"
