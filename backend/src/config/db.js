const mysql = require('mysql2/promise');
require('dotenv').config();

const p = (process.env.DB_PASSWORD || '').trim();
console.log('DB DEBUG:', {
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  user: process.env.DB_USER,
  passLen: p.length,
  passHint: `${p.slice(0, 2)}...${p.slice(-2)}`,
  db: process.env.DB_NAME,
  ssl: process.env.DB_SSL,
});

const pool = mysql.createPool({
  host: (process.env.DB_HOST || 'localhost').trim(),
  port: Number(process.env.DB_PORT) || 3306,
  user: (process.env.DB_USER || 'root').trim(),
  password: p,
  database: (process.env.DB_NAME || 'ventas_crm').trim(),
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  timezone: '+00:00',
  ssl: process.env.DB_SSL === 'true'
    ? { minVersion: 'TLSv1.2', rejectUnauthorized: true }
    : undefined,
});

module.exports = pool;


// const mysql = require('mysql2/promise');
// require('dotenv').config();

// const pool = mysql.createPool({
//   host: process.env.DB_HOST || 'localhost',
//   user: process.env.DB_USER || 'root',
//   password: process.env.DB_PASSWORD || '',
//   database: process.env.DB_NAME || 'ventas_crm',
//   waitForConnections: true,
//   connectionLimit: 10,
//   queueLimit: 0,
//   timezone: '+00:00',
// });

// module.exports = pool;
