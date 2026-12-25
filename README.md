# secops-docker-demo

雲端班「Docker 入門」（18 小時，Google 簡報講義）的示範程式。承接爬蟲課：
把漏洞快照程式（`app/kev_snapshot.py`）和資安公告練習站（`playground/`）包成容器、用 Compose 串資料庫、
檢查自己 image 的 CVE，最後把資安 agent 關進容器。

## 環境
- Ubuntu VM（4 GB RAM 即可）、Docker Engine 25+、compose plugin
- 請先註冊 [Docker Hub](https://hub.docker.com/) 帳號（第 8 格要 push），`docker login`
- 第 16 格用 Trivy（`aquasec/trivy` image，不用安裝、不用帳號）

## 18 格

| 格 | 資料夾 | 主題 | Workshop |
|---|---|---|---|
| 1 | `01-why` | 在我電腦能跑啊 | `workshop/w01` |
| 2 | `02-first` | 安裝與第一個容器 | `workshop/w02` |
| 3 | `03-image` | Image：分層、tag、digest | `workshop/w03` |
| 4 | `04-container` | Container 生命週期與 port | `workshop/w04` |
| 5 | `05-dockerfile` | 第一個 Dockerfile | `workshop/w05` |
| 6 | `06-cache` | build 快取與 .dockerignore | `workshop/w06` |
| 7 | `07-volume-env` | volume 與環境變數 | `workshop/w07` |
| 8 | `08-registry` | 推到 Docker Hub | `workshop/w08` |
| 9 | `09-network` | 容器之間的網路 | `workshop/w09` |
| 10 | `10-compose` | Compose：練習站＋快照 | `workshop/w10` |
| 11 | `11-compose-db` | Compose＋PostgreSQL | `workshop/w11` |
| 12 | `12-health` | 健康檢查與重啟 | `workshop/w12` |
| 13 | `13-multistage` | multi-stage | `workshop/w13` |
| 14 | `14-total` | 總和 Workshop | `14-total/check.sh` |
| 15 | `15-baseline` | 安全基線 | `workshop/w15` |
| 16 | `16-scan` | Trivy 掃描＋對照 KEV | `workshop/w16` |
| 17 | `17-escape` | 容器逃逸（在自己的 VM） | `workshop/w17` |
| 18 | `18-agent` | 把 agent 關進容器 | `workshop/w18` |

每格 `bash NN-xxx/demo.sh` 會印出指令和輸出（簡報上的實測）。Workshop 都「只壞一個地方」。

## 作業
`homework/kev-stack/` 有 3 個 TODO（multi-stage＋非 root、db volume＋healthcheck、KEV 0 個），
`bash homework/check.sh` 各自 ✓／✗。

> 第 17 格會示範掛 docker.sock、--privileged 的後果，只在自己的練習 VM 跑。
