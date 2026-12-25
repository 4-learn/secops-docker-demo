"""每天的漏洞快照：抓練習站的廠商統計，存一份 JSON；有資料庫就順便寫進去。

環境變數（容器裡用 -e 或 compose 設定）：
    PLAYGROUND    練習站網址（預設 GitHub Pages 版）
    OUTPUT_DIR    快照存哪裡（預設 ./output）
    DATABASE_URL  有設才寫資料庫，例如 postgresql://kev:kev@db:5432/kev
"""
import datetime
import json
import os
import pathlib
import sys

import requests

BASE = os.environ.get("PLAYGROUND", "https://4-learn.github.io/secops-crawler-playground/")
OUT = pathlib.Path(os.environ.get("OUTPUT_DIR", "output"))
DB = os.environ.get("DATABASE_URL")


def fetch():
    r = requests.get(BASE + "v1/api/vendors.json", headers={"User-Agent": "kev-snapshot/1.0 (docker-course)"}, timeout=10)
    r.raise_for_status()
    return r.json()


def save_file(data, now):
    OUT.mkdir(parents=True, exist_ok=True)
    path = OUT / f"snapshot-{now:%Y%m%d-%H%M%S}.json"
    path.write_text(json.dumps({"taken_at": now.isoformat(timespec="seconds"), **data}, ensure_ascii=False, indent=1))
    return path


def save_db(data, now):
    import psycopg  # 只有要寫資料庫時才需要
    with psycopg.connect(DB) as conn:
        conn.execute("""CREATE TABLE IF NOT EXISTS snapshots (
                            taken_at timestamptz, vendor text, vuln_count int)""")
        for v in data["vendors"]:
            conn.execute("INSERT INTO snapshots VALUES (%s, %s, %s)", (now, v["slug"], v["vuln_count"]))
        n = conn.execute("SELECT count(DISTINCT taken_at) FROM snapshots").fetchone()[0]
    return n


def main():
    now = datetime.datetime.now(datetime.timezone.utc)
    data = fetch()
    print(f"Python {sys.version.split()[0]}｜來源 {BASE}")
    print(f"{data['count']} 家廠商、{data['total']} 筆漏洞")
    print("寫入", save_file(data, now))
    if DB:
        print("資料庫裡共有", save_db(data, now), "次快照")


if __name__ == "__main__":
    main()
