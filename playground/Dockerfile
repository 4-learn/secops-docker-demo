# 爬蟲課的資安公告練習站（教室版 server.py），包成 image
FROM python:3.12-slim
WORKDIR /srv
ADD https://github.com/4-learn/secops-crawler-playground/archive/refs/heads/main.tar.gz /tmp/pg.tgz
RUN tar -xzf /tmp/pg.tgz --strip-components=1 && rm /tmp/pg.tgz
EXPOSE 8000
# 一定要 --host 0.0.0.0：容器裡的 127.0.0.1 只有容器自己連得到（第 4 格）
CMD ["python", "server.py", "--host", "0.0.0.0", "--port", "8000", "--quiet"]
