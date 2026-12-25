# 第 14 格｜總和 Workshop：每天的漏洞報告（50 分鐘）

從零寫一個 `compose.yaml`，一行 `docker compose up` 就能：
1. 起練習站（`../playground`）並等它健康
2. 起 PostgreSQL（資料放 named volume）並等它健康
3. 跑 `kev-snapshot`（用 `../13-multistage/Dockerfile` 的版本）寫一次快照進資料庫
4. `docker compose down` 再 `up`，資料庫裡的快照次數要 +1，不是從 1 開始

驗收：`bash check.sh` → 三項 ✓
