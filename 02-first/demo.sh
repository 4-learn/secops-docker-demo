#!/bin/bash
# 02｜第一個容器
. "$(dirname "$0")/../lib.sh"
run "docker version --format 'Client {{.Client.Version}} / Server {{.Server.Version}}'"
run 'docker run --name my-first hello-world | head -4'
run "docker ps -a --filter name=my-first --format '{{.Names}}  {{.Image}}  {{.Status}}'"
run docker rm my-first
