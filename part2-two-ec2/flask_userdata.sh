#!/bin/bash

apt update -y

apt install -y python3 python3-flask

cat <<EOF > /home/ubuntu/app.py
from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello():
    return "Flask Backend Running"

app.run(host='0.0.0.0', port=5000)
EOF

nohup python3 /home/ubuntu/app.py > /home/ubuntu/flask.log 2>&1 &
