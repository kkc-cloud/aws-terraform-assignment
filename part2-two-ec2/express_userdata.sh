#!/bin/bash

apt update -y

curl -fsSL https://deb.nodesource.com/setup_22.x | bash -

apt install -y nodejs

mkdir -p /home/ubuntu/express

cd /home/ubuntu/express

npm init -y

npm install express

cat <<EOF > index.js
const express = require('express')
const app = express()

app.get('/', (req,res)=>{
  res.send('Express Frontend Running')
})

app.listen(3000,'0.0.0.0')
EOF

nohup node index.js > /home/ubuntu/express.log 2>&1 &
