from flask import Flask, jsonify
import requests

app = Flask(__name__)

@app.get("/")
def index():
    return jsonify({
        "application": "Wiz Security Lab",
        "purpose": "intentionally outdated demo container"
    })

@app.get("/health")
def health():
    return jsonify({"status": "ok"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
