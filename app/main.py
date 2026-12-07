import os
import socket
from datetime import datetime, timezone

from flask import Flask, jsonify

app = Flask(__name__)

APP_VERSION = os.getenv("APP_VERSION", "0.1.0")


@app.route("/")
def index():
    return jsonify(
        message="Hello from the DevOps project!",
        hostname=socket.gethostname(),
    )


@app.route("/health")
def health():
    return (
        jsonify(status="ok", time=datetime.now(timezone.utc).isoformat()),
        200,
    )


@app.route("/version")
def version():
    return jsonify(version=APP_VERSION)


if __name__ == "__main__":
    port = int(os.getenv("PORT", "5000"))
    app.run(host="0.0.0.0", port=port)
