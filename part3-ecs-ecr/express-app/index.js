const express = require('express');
const app = express();

app.get('/', (req,res)=>{
    res.send('Express ECS Frontend Running');
});

app.listen(3000,'0.0.0.0');
