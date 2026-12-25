# Workshop 05｜build 成功，跑起來卻 ModuleNotFoundError
FROM python:3.12-slim
WORKDIR /app
RUN pip install --no-cache-dir -r requirements.txt || true
COPY kev_snapshot.py .
CMD ["python", "kev_snapshot.py"]
