FROM python:3.12-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY mcp_server.py .
COPY dealpilot/ ./dealpilot/

ENV PORT=8080
EXPOSE 8080

CMD ["sh", "-c", "adk web --port ${PORT:-8080}"]
