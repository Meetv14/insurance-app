const express = require('express');
const cors = require('cors');
const path = require('path');
const { initDB } = require('./database');
const { DB_CONFIG, DB_NAME } = require('./db-config');
const mysql = require('mysql2/promise');

const app = express();
const PORT = 3000;

let pool; // MySQL connection pool

app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// ═══════════════════════════════════════════════════════════
//  DASHBOARD
// ═══════════════════════════════════════════════════════════

app.get('/api/dashboard/stats', async (req, res) => {
  try {
    const [[r1]] = await pool.execute('SELECT COUNT(*) AS count FROM Customer');
    const [[r2]] = await pool.execute("SELECT COUNT(*) AS count FROM Customer_Policy WHERE status = 'active'");
    const [[r3]] = await pool.execute('SELECT COALESCE(SUM(amount_paid), 0) AS total FROM Payment');
    const [[r4]] = await pool.execute("SELECT COUNT(*) AS count FROM Payment WHERE due_date >= CURDATE() AND due_date <= DATE_ADD(CURDATE(), INTERVAL 30 DAY)");
    const [[r5]] = await pool.execute("SELECT COUNT(*) AS count FROM Customer_Policy WHERE status = 'cancelled'");
    const [[r6]] = await pool.execute('SELECT COUNT(*) AS count FROM Company');

    res.json({
      totalCustomers: r1.count,
      activePolicies: r2.count,
      totalPremium: Number(r3.total),
      upcomingDues: r4.count,
      expiredPolicies: r5.count,
      totalCompanies: r6.count
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.get('/api/dashboard/upcoming-dues', async (req, res) => {
  try {
    const [dues] = await pool.execute(`
      SELECT 
        p.payment_id,
        c.name AS customer_name,
        co.company_name,
        pol.policy_id,
        pol.monthly_premium,
        p.amount_paid,
        p.due_date,
        p.payment_date
      FROM Payment p
      JOIN Customer c ON p.customer_id = c.customer_id
      JOIN Policy pol ON p.policy_id = pol.policy_id
      JOIN Company co ON pol.company_id = co.company_id
      WHERE p.due_date >= CURDATE()
      ORDER BY p.due_date ASC
      LIMIT 20
    `);
    res.json(dues);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ═══════════════════════════════════════════════════════════
//  CUSTOMERS
// ═══════════════════════════════════════════════════════════

app.get('/api/customers', async (req, res) => {
  try {
    const { search, status } = req.query;
    let query = 'SELECT * FROM Customer WHERE 1=1';
    const params = [];

    if (search) {
      query += ' AND (name LIKE ? OR email LIKE ? OR contact_number LIKE ?)';
      params.push(`%${search}%`, `%${search}%`, `%${search}%`);
    }
    if (status) {
      query += ' AND status = ?';
      params.push(status);
    }
    query += ' ORDER BY customer_id DESC';

    const [customers] = await pool.execute(query, params);
    res.json(customers);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.get('/api/customers/:id', async (req, res) => {
  try {
    const [rows] = await pool.execute('SELECT * FROM Customer WHERE customer_id = ?', [req.params.id]);
    if (rows.length === 0) return res.status(404).json({ error: 'Customer not found' });
    res.json(rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/customers', async (req, res) => {
  try {
    const { name, contact_number, email, address, monthly_income, status } = req.body;
    const [result] = await pool.execute(
      'INSERT INTO Customer (name, contact_number, email, address, monthly_income, status) VALUES (?, ?, ?, ?, ?, ?)',
      [name, contact_number, email, address, monthly_income, status || 'active']
    );
    res.json({ id: result.insertId, message: 'Customer added successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.put('/api/customers/:id', async (req, res) => {
  try {
    const { name, contact_number, email, address, monthly_income, status } = req.body;
    await pool.execute(
      'UPDATE Customer SET name=?, contact_number=?, email=?, address=?, monthly_income=?, status=? WHERE customer_id=?',
      [name, contact_number, email, address, monthly_income, status, req.params.id]
    );
    res.json({ message: 'Customer updated successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ═══════════════════════════════════════════════════════════
//  COMPANIES
// ═══════════════════════════════════════════════════════════

app.get('/api/companies', async (req, res) => {
  try {
    const { search } = req.query;
    let query = 'SELECT * FROM Company WHERE 1=1';
    const params = [];
    if (search) {
      query += ' AND (company_name LIKE ? OR contact_info LIKE ?)';
      params.push(`%${search}%`, `%${search}%`);
    }
    query += ' ORDER BY company_id DESC';
    const [companies] = await pool.execute(query, params);
    res.json(companies);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/companies', async (req, res) => {
  try {
    const { company_name, contact_info } = req.body;
    const [result] = await pool.execute(
      'INSERT INTO Company (company_name, contact_info) VALUES (?, ?)',
      [company_name, contact_info]
    );
    res.json({ id: result.insertId, message: 'Company added successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.put('/api/companies/:id', async (req, res) => {
  try {
    const { company_name, contact_info } = req.body;
    await pool.execute('UPDATE Company SET company_name=?, contact_info=? WHERE company_id=?',
      [company_name, contact_info, req.params.id]);
    res.json({ message: 'Company updated successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ═══════════════════════════════════════════════════════════
//  POLICIES
// ═══════════════════════════════════════════════════════════

app.get('/api/policies', async (req, res) => {
  try {
    const { search } = req.query;
    let query = `
      SELECT p.*, c.company_name 
      FROM Policy p 
      JOIN Company c ON p.company_id = c.company_id 
      WHERE 1=1
    `;
    const params = [];
    if (search) {
      query += ' AND (c.company_name LIKE ? OR CAST(p.policy_id AS CHAR) LIKE ?)';
      params.push(`%${search}%`, `%${search}%`);
    }
    query += ' ORDER BY p.policy_id DESC';
    const [policies] = await pool.execute(query, params);
    res.json(policies);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/policies', async (req, res) => {
  try {
    const { company_id, coverage_amount, duration_years, monthly_premium } = req.body;
    const [result] = await pool.execute(
      'INSERT INTO Policy (company_id, coverage_amount, duration_years, monthly_premium) VALUES (?, ?, ?, ?)',
      [company_id, coverage_amount, duration_years, monthly_premium]
    );
    res.json({ id: result.insertId, message: 'Policy added successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.put('/api/policies/:id', async (req, res) => {
  try {
    const { company_id, coverage_amount, duration_years, monthly_premium } = req.body;
    await pool.execute(
      'UPDATE Policy SET company_id=?, coverage_amount=?, duration_years=?, monthly_premium=? WHERE policy_id=?',
      [company_id, coverage_amount, duration_years, monthly_premium, req.params.id]
    );
    res.json({ message: 'Policy updated successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ═══════════════════════════════════════════════════════════
//  CUSTOMER-POLICY ASSIGNMENTS
// ═══════════════════════════════════════════════════════════

app.get('/api/customer-policies', async (req, res) => {
  try {
    const { search, status } = req.query;
    let query = `
      SELECT cp.*, c.name AS customer_name, p.policy_id, p.monthly_premium,
             p.coverage_amount, p.duration_years, co.company_name
      FROM Customer_Policy cp
      JOIN Customer c ON cp.customer_id = c.customer_id
      JOIN Policy p ON cp.policy_id = p.policy_id
      JOIN Company co ON p.company_id = co.company_id
      WHERE 1=1
    `;
    const params = [];
    if (search) {
      query += ' AND (c.name LIKE ? OR co.company_name LIKE ?)';
      params.push(`%${search}%`, `%${search}%`);
    }
    if (status) {
      query += ' AND cp.status = ?';
      params.push(status);
    }
    query += ' ORDER BY cp.customer_policy_id DESC';
    const [assignments] = await pool.execute(query, params);
    res.json(assignments);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/customer-policies', async (req, res) => {
  try {
    const { customer_id, policy_id, start_date, status } = req.body;
    const [result] = await pool.execute(
      'INSERT INTO Customer_Policy (customer_id, policy_id, start_date, status) VALUES (?, ?, ?, ?)',
      [customer_id, policy_id, start_date, status || 'active']
    );
    res.json({ id: result.insertId, message: 'Policy assigned successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.put('/api/customer-policies/:id', async (req, res) => {
  try {
    const { status } = req.body;
    await pool.execute('UPDATE Customer_Policy SET status=? WHERE customer_policy_id=?',
      [status, req.params.id]);
    res.json({ message: 'Assignment updated successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ═══════════════════════════════════════════════════════════
//  PAYMENTS
// ═══════════════════════════════════════════════════════════

app.get('/api/payments', async (req, res) => {
  try {
    const { search, customer_id } = req.query;
    let query = `
      SELECT pay.*, c.name AS customer_name, co.company_name, pol.monthly_premium
      FROM Payment pay
      JOIN Customer c ON pay.customer_id = c.customer_id
      JOIN Policy pol ON pay.policy_id = pol.policy_id
      JOIN Company co ON pol.company_id = co.company_id
      WHERE 1=1
    `;
    const params = [];
    if (search) {
      query += ' AND (c.name LIKE ? OR co.company_name LIKE ?)';
      params.push(`%${search}%`, `%${search}%`);
    }
    if (customer_id) {
      query += ' AND pay.customer_id = ?';
      params.push(customer_id);
    }
    query += ' ORDER BY pay.payment_date DESC LIMIT 100';
    const [payments] = await pool.execute(query, params);
    res.json(payments);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.get('/api/payments/history/:customerId', async (req, res) => {
  try {
    const [payments] = await pool.execute(`
      SELECT pay.*, c.name AS customer_name, co.company_name, pol.monthly_premium
      FROM Payment pay
      JOIN Customer c ON pay.customer_id = c.customer_id
      JOIN Policy pol ON pay.policy_id = pol.policy_id
      JOIN Company co ON pol.company_id = co.company_id
      WHERE pay.customer_id = ?
      ORDER BY pay.payment_date DESC
    `, [req.params.customerId]);
    res.json(payments);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/payments', async (req, res) => {
  try {
    const { customer_id, policy_id, amount_paid, payment_date, due_date } = req.body;
    const [result] = await pool.execute(
      'INSERT INTO Payment (customer_id, policy_id, amount_paid, payment_date, due_date) VALUES (?, ?, ?, ?, ?)',
      [customer_id, policy_id, amount_paid, payment_date, due_date]
    );
    res.json({ id: result.insertId, message: 'Payment recorded successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ═══════════════════════════════════════════════════════════
//  CATCH-ALL — serve SPA
// ═══════════════════════════════════════════════════════════

app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

// ─── START ────────────────────────────────────────────────
async function start() {
  // Initialize database (creates DB, tables, seeds data)
  await initDB();

  // Create connection pool for the server
  pool = mysql.createPool({
    ...DB_CONFIG,
    database: DB_NAME,
    waitForConnections: true,
    connectionLimit: 10,
  });

  app.listen(PORT, () => {
    console.log(`🚀 Insurance Brokerage Management System running at http://localhost:${PORT}`);
    console.log(`📦 Connected to MySQL database: ${DB_NAME}`);
  });
}

start().catch(err => {
  console.error('❌ Failed to start server:', err.message);
  if (err.message.includes('Access denied')) {
    console.error('   → Please check your MySQL password in db-config.js');
  }
  if (err.message.includes('ECONNREFUSED')) {
    console.error('   → Please make sure MySQL Server is running');
  }
  process.exit(1);
});
