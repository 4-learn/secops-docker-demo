#!/bin/bash
# 16｜用 Trivy 掃 image 的 CVE，再對照 CISA KEV：哪些是「已遭利用」的
. "$(dirname "$0")/../lib.sh"
trivy() { docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v trivy-cache:/root/.cache aquasec/trivy:0.58.2 "$@"; }
curl -s -o /tmp/kev.json https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json
for img in kev-snapshot:full kev-snapshot:multi; do
  trivy image -q --scanners vuln --format json $img > /tmp/scan.json 2>/dev/null
  echo "\$ trivy image $img"
  python3 kev_match.py /tmp/scan.json /tmp/kev.json
  echo
done
run "docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v trivy-cache:/root/.cache aquasec/trivy:0.58.2 image -q --scanners vuln --severity CRITICAL kev-snapshot:full 2>/dev/null | grep -E '^│ [a-z]' | head -6"
