FROM python:3.12-slim
WORKDIR /app
ENV PORT=8080 PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
COPY . .
RUN pip install --no-cache-dir -r requirements.txt
RUN chown -R 10001:10001 /app
USER 10001:10001
EXPOSE 8080
CMD ["python","app.py"]
