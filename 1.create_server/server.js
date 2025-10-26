const htpps = require('http');

const server = htpps.createServer((req,res)=>{
    res.writeHead(200,{'content-type':'text/plain'});
    res.end("Welcome To The Our WebSite😎😎")
    
});

const port = 3000;

server.listen(port,()=>{
    console.log(`Server is Ready And Start: http://localhost:${port}`);    
});