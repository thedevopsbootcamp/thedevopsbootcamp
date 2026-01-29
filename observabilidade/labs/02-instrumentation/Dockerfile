FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY ecommerce-api.py .
CMD ["python", "ecommerce-api.py"]
