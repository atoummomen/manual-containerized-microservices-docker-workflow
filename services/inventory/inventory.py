from flask import Flask, jsonify
import os
import socket

app = Flask(__name__)

stock = 3
instance_name = os.getenv("INSTANCE_NAME", socket.gethostname())

@app.route("/stock", methods=["GET"])
def get_stock():
    return jsonify({
        "instance": instance_name,
        "stock": stock
    })

@app.route("/reserve", methods=["POST"])
def reserve():
    global stock
    print(f"[{instance_name}] reserve request received")

    if stock > 0:
        stock -= 1
        return jsonify({
            "instance": instance_name,
            "result": "reserved",
            "stock": stock
        })
    else:
        return jsonify({
            "instance": instance_name,
            "result": "out_of_stock"
        }), 400

@app.route("/reset", methods=["POST"])
def reset():
    global stock
    stock = 3
    return jsonify({
        "instance": instance_name,
        "stock": stock
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
