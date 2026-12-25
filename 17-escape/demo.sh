#!/bin/bash
# 17｜為什麼不能掛 docker.sock、不能 --privileged：在自己的 lab VM 示範
. "$(dirname "$0")/../lib.sh"
docker pull -q docker:cli >/dev/null; docker pull -q alpine >/dev/null
echo "# 一般容器：看不到主機的檔案"
run "docker run --rm alpine cat /etc/hostname"
echo "# 掛了 docker.sock 的容器：可以叫主機的 Docker 再開一個容器，把主機根目錄掛進去"
run "docker run --rm -v /var/run/docker.sock:/var/run/docker.sock docker:cli docker run --rm -v /:/host alpine cat /host/etc/hostname"
run "docker run --rm -v /var/run/docker.sock:/var/run/docker.sock docker:cli docker run --rm -v /:/host alpine sh -c 'ls /host/home'"
echo "# --privileged：直接看得到主機的磁碟"
run "docker run --rm alpine sh -c 'ls /dev | grep -cE \"^(sd|vd|nvme|dm-)\"'"
run "docker run --rm --privileged alpine sh -c 'ls /dev | grep -E \"^(sd|vd|nvme|dm-)\" | head -4'"
