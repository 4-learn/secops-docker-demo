# Workshop 06｜每改一行程式，build 都要重裝全部套件
FROM python:3.12-slim
WORKDIR /app
COPY kev_snapshot.py requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
CMD ["python", "kev_snapshot.py"]
