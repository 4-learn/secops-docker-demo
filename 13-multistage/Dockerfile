# 13｜multi-stage：第一階段裝套件，第二階段只帶走裝好的 venv
# 第一階段用完整版：有 gcc，要編譯套件也沒問題
FROM python:3.12 AS builder
WORKDIR /app
RUN python -m venv /venv
COPY requirements.txt .
RUN /venv/bin/pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim
WORKDIR /app
COPY --from=builder /venv /venv
COPY kev_snapshot.py .
ENV PATH=/venv/bin:$PATH
CMD ["python", "kev_snapshot.py"]
