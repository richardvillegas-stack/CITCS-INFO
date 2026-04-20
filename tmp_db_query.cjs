const mysql=require('mysql2');
const pool=mysql.createPool({host:'127.0.0.1',user:'root',password:'',database:'citcs'});
pool.query('SELECT id,title,file_path,approval_status FROM research', (err,rows)=>{
  if(err){console.error('error',err);process.exit(1);} 
  console.log(rows);
  pool.end();
});
