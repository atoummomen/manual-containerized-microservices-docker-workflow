from flask import Flask, jsonify
import requests

app = Flask(__name__)

INVENTORY_URL = "http://inventory:5000"
NOTIFY_URL = "http://notification:6000"

@app.route("/order", methods=["POST"])
def create_order():
    # 1. ask inventory to reserve
    r = requests.post(f"{INVENTORY_URL}/reserve")

    if r.status_code != 200:
        return jsonify({"order": "failed", "reason": "out_of_stock"}), 400

    # 2. notify
    requests.post(f"{NOTIFY_URL}/notify")

    # 3. respond to client
    return jsonify({"order": "confirmed"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
