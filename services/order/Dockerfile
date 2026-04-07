FROM python:3.8-slim
RUN pip install flask requests
COPY order.py /app/order.py
WORKDIR /app
CMD ["python", "order.py"]
