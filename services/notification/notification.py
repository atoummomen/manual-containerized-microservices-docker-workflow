from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/notify", methods=["POST"])
def notify():
    print("Notification sent: Order confirmed")
    return jsonify({"status": "notified"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=6000)
