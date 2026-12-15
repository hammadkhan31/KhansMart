require('dotenv').config();
module.exports = {
  port: process.env.PORT || 3000,
  db: {
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'khans_mart',
    waitForConnections: true,
    connectionLimit: 10
  },
  jwtSecret: process.env.JWT_SECRET || 'development_secret_change_me'
};