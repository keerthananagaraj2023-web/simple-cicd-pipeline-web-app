const http = require('node:http');
function handler(req,res){
 res.setHeader('Content-Type','application/json');
 if(req.url==='/'||req.url==='/health'){res.statusCode=200;res.end(JSON.stringify({message:'Hello CI/CD Pipeline',version:process.env.APP_VERSION||'v2'}));}
else{res.statusCode=404;res.end(JSON.stringify({error:'Not found'}));}
}
if(require.main===module){http.createServer(handler).listen(Number(process.env.PORT||3000),'0.0.0.0');}
module.exports={handler};
