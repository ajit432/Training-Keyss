const xyz = require('express');

const app = xyz();

app.get('/',(req,res)=>{
    res.send("Hello World!");
});

app.get('/home',(req,res)=>{
    res.send(" Welcome To Home Page");
});

app.listen(3000,()=>{
    console.log('Server is running on http://localhost:3000');
})
