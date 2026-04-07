FROM python:3.8-slim
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
RUN pip install flask
COPY inventory.py /app/inventory.py
WORKDIR /app
CMD ["python", "inventory.py"]
