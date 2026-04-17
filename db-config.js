// ═══════════════════════════════════════════════════════════
//  MySQL Database Configuration
//  Uses environment variables for deployment,
//  falls back to local values for development
// ═══════════════════════════════════════════════════════════

const DB_CONFIG = {
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || 'MKVaswani#140306',
  port: parseInt(process.env.DB_PORT) || 3306,
};

const DB_NAME = process.env.DB_NAME || 'insurance_brokerage';

module.exports = { DB_CONFIG, DB_NAME };
