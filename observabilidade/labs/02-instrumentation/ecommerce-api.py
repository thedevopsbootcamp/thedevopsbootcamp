from flask import Flask, jsonify, request
from prometheus_client import Counter, Gauge, Histogram, Summary, generate_latest, REGISTRY
import random
import time
import threading

app = Flask(__name__)

# MÉTRICAS PROMETHEUS
http_requests_total = Counter('http_requests_total', 'Total requests', ['method', 'endpoint', 'status'])
sales_total = Counter('sales_total', 'Total sales', ['product'])
product_stock = Gauge('product_stock', 'Stock quantity', ['product'])
http_request_duration = Histogram('http_request_duration_seconds', 'Latency', ['method', 'endpoint'])

products = {'laptop': 100, 'smartphone': 250, 'mouse': 450}

for p, s in products.items():
    product_stock.labels(product=p).set(s)

@app.route('/purchase', methods=['POST'])
def purchase():
    start = time.time()
    data = request.json or {}
    product = data.get('product')
    
    if product in products and products[product] > 0:
        products[product] -= 1
        product_stock.labels(product=product).set(products[product])
        sales_total.labels(product=product).inc()
        status = '200'
    else:
        status = '400'
    
    http_requests_total.labels(method='POST', endpoint='/purchase', status=status).inc()
    http_request_duration.labels(method='POST', endpoint='/purchase').observe(time.time() - start)
    return jsonify({'status': status})

@app.route('/metrics')
def metrics():
    return generate_latest(REGISTRY), 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
