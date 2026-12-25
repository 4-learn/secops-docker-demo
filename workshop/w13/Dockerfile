# Workshop 13｜multi-stage 之後，跑起來找不到 requests
FROM python:3.12 AS builder
RUN python -m venv /venv
COPY requirements.txt .
RUN /venv/bin/pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim
WORKDIR /app
COPY kev_snapshot.py .
ENV PATH=/venv/bin:$PATH
CMD ["python", "kev_snapshot.py"]
