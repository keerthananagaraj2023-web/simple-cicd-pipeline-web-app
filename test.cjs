const {test}=require('node:test');const assert=require('node:assert/strict');const {handler}=require('./app');
for(const [url,status] of [['/',200],['/health',200],['/missing',404]])test(url,()=>{let body='';const res={setHeader(){},end(value){body=value}};handler({url},res);assert.equal(res.statusCode,status);assert.ok(JSON.parse(body));});
