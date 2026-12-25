# Workshop 16｜掃描結果有一個 KEV「已遭利用」的 CVE，改一行讓它變 0
FROM python:3.12
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY kev_snapshot.py .
CMD ["python", "kev_snapshot.py"]
