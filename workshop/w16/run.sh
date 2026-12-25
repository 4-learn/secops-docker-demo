#!/bin/bash
cd "$(dirname "$0")"; docker build -q -t w16 . >/dev/null
[ -f /tmp/kev.json ] || curl -s -o /tmp/kev.json https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v trivy-cache:/root/.cache aquasec/trivy:0.58.2 image -q --scanners vuln --format json w16 > /tmp/w16.json 2>/dev/null
python3 kev_match.py /tmp/w16.json /tmp/kev.json; docker rmi -f w16 >/dev/null
