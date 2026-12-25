# 第 5 格：最基本的 Dockerfile（第 6、13、15 格會一步步改好）
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY kev_snapshot.py .
CMD ["python", "kev_snapshot.py"]
