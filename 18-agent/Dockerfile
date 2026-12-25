FROM python:3.12-slim
RUN useradd --uid 10001 --no-create-home agent
WORKDIR /app
COPY agent.py .
USER agent
ENTRYPOINT ["python", "agent.py"]
