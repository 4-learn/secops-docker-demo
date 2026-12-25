# Workshop 15｜改成非 root 之後，寫不進 /data
FROM python:3.12-slim
RUN useradd --uid 10001 --no-create-home app
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY kev_snapshot.py .
ENV OUTPUT_DIR=/data
USER app
CMD ["python", "kev_snapshot.py"]
