#!/bin/bash

dnf update -y

dnf install -y python3 git

curl -fsSL https://rpm.nodesource.com/setup_18.x | bash -

dnf install -y nodejs

pip3 install flask

cat <<EOF > /home/ec2-user/app.py
from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello():
    return "Flask Backend Running"

app.run(host='0.0.0.0',port=5000)
EOF

nohup python3 /home/ec2-user/app.py > /tmp/flask.log 2>&1 &

mkdir -p /home/ec2-user/express

cd /home/ec2-user/express

npm init -y

npm install express

cat <<EOF > index.js
const express=require('express')
const app=express()

app.get('/',(req,res)=>{
res.send('Express Frontend Running')
})

app.listen(3000)
EOF

nohup node index.js > /tmp/express.log 2>&1 &
