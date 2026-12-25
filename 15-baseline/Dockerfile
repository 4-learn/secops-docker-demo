# 15｜安全基線：不用 root 跑
FROM python:3.12 AS builder
RUN python -m venv /venv
COPY requirements.txt .
RUN /venv/bin/pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim
# 建一個沒有特權的使用者（Dockerfile 的註解只能自己一行）
RUN useradd --uid 10001 --no-create-home app \
 && mkdir /data && chown app /data
WORKDIR /app
COPY --from=builder /venv /venv
COPY kev_snapshot.py .
ENV PATH=/venv/bin:$PATH OUTPUT_DIR=/data
# 之後的指令、容器裡的程式都用 app 身分
USER app
CMD ["python", "kev_snapshot.py"]
