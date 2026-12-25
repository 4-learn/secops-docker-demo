# 作業：能跑，但又大又不安全
#
# TODO 1（第 13、15 格）：改成 multi-stage，並且不用 root 跑
#   - 第一階段 FROM python:3.12 AS builder：建 /venv、裝 requirements.txt
#   - 第二階段 FROM python:3.12-slim：只 COPY --from=builder /venv，建 uid 10001 的使用者、USER 它
#   - OUTPUT_DIR=/data，/data 要讓那個使用者寫得進去
#   過關：image 小於 300 MB；容器 id 不是 root；快照寫得進 /data
FROM python:3.12
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY kev_snapshot.py .
CMD ["python", "kev_snapshot.py"]
