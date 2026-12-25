# TODO 3（第 16 格）：掃描到「沒有 KEV 已遭利用的 CVE」

`bash ../check.sh` 會用 Trivy 掃 `kev-stack:hw`，再用 `kev_match.py` 對照 CISA KEV。
過關：「其中在 KEV（已遭利用）：0 個」。

提示：CVE 多半來自 base image 裡用不到的系統套件。TODO 1 做對，這一項通常也會一起過。
如果還有，查查是哪個套件、能不能換更小的 base image。
