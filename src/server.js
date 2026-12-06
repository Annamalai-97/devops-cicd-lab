const app = require('./app')

const PORT = process.env.PORT || 3000;

const server = app.listen(PORT,'0.0.0.0',()=>{
console.log(`Server running in port ${PORT}`)});

function shutdown(signal){
console.log(`${signal} received. Shutting down.`);
server.close ((err)=>{
process.exit(err ?1 : 0);
});
setTimeout(()=> process.exit(1),10000).unref();
}
process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));

