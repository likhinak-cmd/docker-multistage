
# Stage 1: Build stage
FROM python:3.12 AS stageone

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Stage 2: Final stage
FROM python:3.12-slim

WORKDIR /app

# Copy installed dependencies
COPY --from=stageone /usr/local/lib/python3.12/site-packages/ /usr/local/lib/python3.12/site-packages/

# Copy application code
COPY --from=stageone /app /app

EXPOSE 5000

CMD ["python", "app.py"]
