
#--------Stage 1:Build stage
FROM python:3.12 AS StageOne

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

#-------------Stage 2 : Final stage

FROM python:3.12-slim

WORKDIR /app

# Copy the built dependencies from the backend-builder stage

COPY --from=StageOne /usr/local/lib/python3.12/site-packages/ /usr/local/lib/python3.12/site-packages/

# Copy the application code from the StageOne stage

COPY --from=StageOne /app /app

EXPOSE 5000

CMD ["python", "app.py"]