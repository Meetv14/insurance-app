-- ═══════════════════════════════════════════════════════════════════════
--  INSURANCE BROKERAGE MANAGEMENT SYSTEM
--  MySQL Workbench SQL Script
--  Generated for DBMS Project Presentation
-- ═══════════════════════════════════════════════════════════════════════

-- ─────────────────────────────────────────────────────────────────────
--  1. CREATE DATABASE
-- ─────────────────────────────────────────────────────────────────────

DROP DATABASE IF EXISTS insurance_brokerage;
CREATE DATABASE insurance_brokerage;
USE insurance_brokerage;


-- ─────────────────────────────────────────────────────────────────────
--  2. CREATE TABLES
-- ─────────────────────────────────────────────────────────────────────

-- Customer Table
CREATE TABLE Customer (
    customer_id    INT AUTO_INCREMENT PRIMARY KEY,
    name           VARCHAR(100)   NOT NULL,
    contact_number VARCHAR(15)    NOT NULL,
    email          VARCHAR(100)   NOT NULL,
    address        VARCHAR(255)   NOT NULL,
    monthly_income DECIMAL(12,2)  NOT NULL,
    status         ENUM('active', 'inactive') NOT NULL DEFAULT 'active'
);

-- Company Table
CREATE TABLE Company (
    company_id   INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100)  NOT NULL,
    contact_info VARCHAR(255)  NOT NULL
);

-- Policy Table
CREATE TABLE Policy (
    policy_id       INT AUTO_INCREMENT PRIMARY KEY,
    company_id      INT            NOT NULL,
    coverage_amount DECIMAL(14,2)  NOT NULL,
    duration_years  INT            NOT NULL,
    monthly_premium DECIMAL(10,2)  NOT NULL,
    FOREIGN KEY (company_id) REFERENCES Company(company_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Customer_Policy (Junction / Assignment Table)
CREATE TABLE Customer_Policy (
    customer_policy_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id        INT  NOT NULL,
    policy_id          INT  NOT NULL,
    start_date         DATE NOT NULL,
    status             ENUM('active', 'cancelled') NOT NULL DEFAULT 'active',
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (policy_id) REFERENCES Policy(policy_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Payment Table
CREATE TABLE Payment (
    payment_id   INT AUTO_INCREMENT PRIMARY KEY,
    customer_id  INT            NOT NULL,
    policy_id    INT            NOT NULL,
    amount_paid  DECIMAL(10,2)  NOT NULL,
    payment_date DATE           NOT NULL,
    due_date     DATE           NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (policy_id) REFERENCES Policy(policy_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);


-- ─────────────────────────────────────────────────────────────────────
--  3. INSERT SEED DATA
-- ─────────────────────────────────────────────────────────────────────

-- ── 3.1  Customers (20 records) ──────────────────────────────────────

INSERT INTO Customer (name, contact_number, email, address, monthly_income, status) VALUES
('Aarav Sharma',    '9876543210', 'aarav.sharma@email.com',    '12 MG Road, Mumbai',            85000,  'active'),
('Priya Patel',     '9876543211', 'priya.patel@email.com',     '45 Nehru Nagar, Delhi',         72000,  'active'),
('Rohan Gupta',     '9876543212', 'rohan.gupta@email.com',     '78 Park Street, Kolkata',       95000,  'active'),
('Sneha Reddy',     '9876543213', 'sneha.reddy@email.com',     '23 Banjara Hills, Hyderabad',   68000,  'active'),
('Vikram Singh',    '9876543214', 'vikram.singh@email.com',    '56 Civil Lines, Jaipur',        110000, 'active'),
('Ananya Iyer',     '9876543215', 'ananya.iyer@email.com',     '89 Anna Nagar, Chennai',        78000,  'active'),
('Karan Malhotra',  '9876543216', 'karan.malhotra@email.com',  '34 Sector 17, Chandigarh',      92000,  'active'),
('Divya Nair',      '9876543217', 'divya.nair@email.com',      '67 Marine Drive, Kochi',        63000,  'active'),
('Amit Joshi',      '9876543218', 'amit.joshi@email.com',      '11 FC Road, Pune',              88000,  'active'),
('Neha Kapoor',     '9876543219', 'neha.kapoor@email.com',     '22 Connaught Place, Delhi',     105000, 'active'),
('Rajesh Kumar',    '9876543220', 'rajesh.kumar@email.com',    '90 Residency Road, Bangalore',  75000,  'active'),
('Meera Desai',     '9876543221', 'meera.desai@email.com',     '15 CG Road, Ahmedabad',         67000,  'active'),
('Sanjay Verma',    '9876543222', 'sanjay.verma@email.com',    '44 Mall Road, Shimla',          58000,  'inactive'),
('Pooja Mehta',     '9876543223', 'pooja.mehta@email.com',     '77 Station Road, Lucknow',      71000,  'active'),
('Arjun Rao',       '9876543224', 'arjun.rao@email.com',       '33 MG Road, Mangalore',         82000,  'active'),
('Kavita Saxena',   '9876543225', 'kavita.saxena@email.com',   '55 Hazratganj, Lucknow',        69000,  'active'),
('Manish Tiwari',   '9876543226', 'manish.tiwari@email.com',   '88 Boring Road, Patna',         54000,  'inactive'),
('Ritu Agarwal',    '9876543227', 'ritu.agarwal@email.com',    '21 Camac Street, Kolkata',      97000,  'active'),
('Deepak Chandra',  '9876543228', 'deepak.chandra@email.com',  '66 Rajpur Road, Dehradun',      61000,  'active'),
('Swati Bhatt',     '9876543229', 'swati.bhatt@email.com',     '10 Law Garden, Ahmedabad',      73000,  'active');


-- ── 3.2  Companies (8 records) ───────────────────────────────────────

INSERT INTO Company (company_name, contact_info) VALUES
('LIC of India',         'support@licindia.in | 1800-227-717'),
('HDFC Life',            'service@hdfclife.com | 1800-266-9777'),
('ICICI Prudential',     'care@iciciprulife.com | 1860-266-7766'),
('SBI Life Insurance',   'info@sbilife.co.in | 1800-267-9090'),
('Max Life Insurance',   'service@maxlifeinsurance.com | 1860-120-5577'),
('Bajaj Allianz',        'customercare@bajajallianz.co.in | 1800-209-5858'),
('Tata AIA Life',        'customercare@tataaia.com | 1800-267-9966'),
('Kotak Life Insurance', 'service@kotaklife.com | 1800-209-4150');


-- ── 3.3  Policies (15 records) ───────────────────────────────────────

INSERT INTO Policy (company_id, coverage_amount, duration_years, monthly_premium) VALUES
(1,  2500000, 20,  2500),
(1,  1000000, 15,  1500),
(2,  5000000, 25,  4200),
(2,  2000000, 10,  3100),
(3,  7500000, 30,  5500),
(3,  3000000, 15,  2800),
(4,  1500000, 20,  1800),
(4,  5000000, 25,  4500),
(5, 10000000, 30,  7200),
(5,  2000000, 15,  2200),
(6,  3500000, 20,  3000),
(6,  1000000, 10,  1200),
(7,  4000000, 25,  3800),
(7,  7500000, 30,  5800),
(8,  2500000, 20,  2600);


-- ── 3.4  Customer-Policy Assignments (25 records) ────────────────────

INSERT INTO Customer_Policy (customer_id, policy_id, start_date, status) VALUES
(1,  1,  '2023-01-15', 'active'),
(1,  5,  '2023-06-10', 'active'),
(2,  3,  '2022-11-20', 'active'),
(2,  7,  '2024-03-01', 'active'),
(3,  2,  '2023-04-05', 'active'),
(3,  9,  '2022-08-18', 'cancelled'),
(4,  4,  '2024-01-10', 'active'),
(4,  11, '2023-09-22', 'active'),
(5,  6,  '2022-05-30', 'active'),
(5,  13, '2023-12-01', 'active'),
(6,  8,  '2024-02-14', 'active'),
(6,  10, '2023-07-20', 'cancelled'),
(7,  1,  '2023-03-08', 'active'),
(7,  14, '2024-06-15', 'active'),
(8,  12, '2022-10-11', 'active'),
(9,  3,  '2023-08-25', 'active'),
(9,  15, '2024-04-02', 'active'),
(10, 5,  '2022-12-19', 'active'),
(10, 9,  '2023-11-07', 'active'),
(11, 7,  '2024-01-30', 'active'),
(12, 2,  '2023-05-14', 'active'),
(14, 11, '2024-03-22', 'active'),
(15, 4,  '2022-09-18', 'active'),
(16, 13, '2023-10-05', 'active'),
(18, 8,  '2024-05-12', 'active');


-- ── 3.5  Payments (79 past + 15 upcoming = 94 records) ───────────────

-- Past Payments
INSERT INTO Payment (customer_id, policy_id, amount_paid, payment_date, due_date) VALUES
(1,  1,  2500, '2025-01-15', '2025-01-15'),
(1,  1,  2500, '2025-02-15', '2025-02-15'),
(1,  1,  2500, '2025-03-15', '2025-03-15'),
(1,  1,  2500, '2025-04-14', '2025-04-15'),
(1,  5,  5500, '2025-01-10', '2025-01-10'),
(1,  5,  5500, '2025-02-10', '2025-02-10'),
(1,  5,  5500, '2025-03-10', '2025-03-10'),
(2,  3,  4200, '2025-01-20', '2025-01-20'),
(2,  3,  4200, '2025-02-20', '2025-02-20'),
(2,  3,  4200, '2025-03-20', '2025-03-20'),
(2,  3,  4200, '2025-04-19', '2025-04-20'),
(2,  7,  1800, '2025-02-01', '2025-02-01'),
(2,  7,  1800, '2025-03-01', '2025-03-01'),
(3,  2,  1500, '2025-01-05', '2025-01-05'),
(3,  2,  1500, '2025-02-05', '2025-02-05'),
(3,  2,  1500, '2025-03-05', '2025-03-05'),
(3,  2,  1500, '2025-04-05', '2025-04-05'),
(4,  4,  3100, '2025-01-10', '2025-01-10'),
(4,  4,  3100, '2025-02-10', '2025-02-10'),
(4,  4,  3100, '2025-03-10', '2025-03-10'),
(4,  11, 3000, '2025-01-22', '2025-01-22'),
(4,  11, 3000, '2025-02-22', '2025-02-22'),
(4,  11, 3000, '2025-03-22', '2025-03-22'),
(5,  6,  2800, '2025-01-30', '2025-01-30'),
(5,  6,  2800, '2025-02-28', '2025-02-28'),
(5,  6,  2800, '2025-03-30', '2025-03-30'),
(5,  13, 3800, '2025-01-01', '2025-01-01'),
(5,  13, 3800, '2025-02-01', '2025-02-01'),
(5,  13, 3800, '2025-03-01', '2025-03-01'),
(5,  13, 3800, '2025-04-01', '2025-04-01'),
(6,  8,  4500, '2025-02-14', '2025-02-14'),
(6,  8,  4500, '2025-03-14', '2025-03-14'),
(7,  1,  2500, '2025-01-08', '2025-01-08'),
(7,  1,  2500, '2025-02-08', '2025-02-08'),
(7,  1,  2500, '2025-03-08', '2025-03-08'),
(7,  1,  2500, '2025-04-08', '2025-04-08'),
(7,  14, 5800, '2025-01-15', '2025-01-15'),
(7,  14, 5800, '2025-02-15', '2025-02-15'),
(7,  14, 5800, '2025-03-15', '2025-03-15'),
(8,  12, 1200, '2025-01-11', '2025-01-11'),
(8,  12, 1200, '2025-02-11', '2025-02-11'),
(8,  12, 1200, '2025-03-11', '2025-03-11'),
(9,  3,  4200, '2025-01-25', '2025-01-25'),
(9,  3,  4200, '2025-02-25', '2025-02-25'),
(9,  3,  4200, '2025-03-25', '2025-03-25'),
(9,  15, 2600, '2025-04-02', '2025-04-02'),
(10, 5,  5500, '2025-01-19', '2025-01-19'),
(10, 5,  5500, '2025-02-19', '2025-02-19'),
(10, 5,  5500, '2025-03-19', '2025-03-19'),
(10, 9,  7200, '2025-01-07', '2025-01-07'),
(10, 9,  7200, '2025-02-07', '2025-02-07'),
(10, 9,  7200, '2025-03-07', '2025-03-07'),
(11, 7,  1800, '2025-02-28', '2025-02-28'),
(11, 7,  1800, '2025-03-30', '2025-03-30'),
(12, 2,  1500, '2025-01-14', '2025-01-14'),
(12, 2,  1500, '2025-02-14', '2025-02-14'),
(12, 2,  1500, '2025-03-14', '2025-03-14'),
(14, 11, 3000, '2025-03-22', '2025-03-22'),
(15, 4,  3100, '2025-01-18', '2025-01-18'),
(15, 4,  3100, '2025-02-18', '2025-02-18'),
(15, 4,  3100, '2025-03-18', '2025-03-18'),
(16, 13, 3800, '2025-01-05', '2025-01-05'),
(16, 13, 3800, '2025-02-05', '2025-02-05'),
(18, 8,  4500, '2025-05-12', '2025-05-12');

-- Upcoming / Future Due Payments
INSERT INTO Payment (customer_id, policy_id, amount_paid, payment_date, due_date) VALUES
(1,  1,  2500, '2026-04-15', '2026-04-15'),
(1,  5,  5500, '2026-04-10', '2026-04-10'),
(2,  3,  4200, '2026-04-20', '2026-04-20'),
(3,  2,  1500, '2026-04-05', '2026-04-05'),
(4,  4,  3100, '2026-04-10', '2026-04-10'),
(5,  6,  2800, '2026-04-30', '2026-04-30'),
(7,  1,  2500, '2026-04-08', '2026-04-08'),
(9,  3,  4200, '2026-04-25', '2026-04-25'),
(10, 5,  5500, '2026-04-19', '2026-04-19'),
(10, 9,  7200, '2026-05-07', '2026-05-07'),
(11, 7,  1800, '2026-04-30', '2026-04-30'),
(14, 11, 3000, '2026-04-22', '2026-04-22'),
(15, 4,  3100, '2026-04-18', '2026-04-18'),
(16, 13, 3800, '2026-05-05', '2026-05-05'),
(18, 8,  4500, '2026-05-12', '2026-05-12');


-- ═══════════════════════════════════════════════════════════════════════
--  4. SAMPLE QUERIES (for demonstration / presentation)
-- ═══════════════════════════════════════════════════════════════════════

-- 4.1  Dashboard Statistics
SELECT
    (SELECT COUNT(*) FROM Customer)                                           AS total_customers,
    (SELECT COUNT(*) FROM Customer_Policy WHERE status = 'active')            AS active_policies,
    (SELECT COALESCE(SUM(amount_paid), 0) FROM Payment)                       AS total_premium_collected,
    (SELECT COUNT(*) FROM Customer_Policy WHERE status = 'cancelled')         AS cancelled_policies,
    (SELECT COUNT(*) FROM Company)                                            AS total_companies;

-- 4.2  List all active customers with their policies and company names
SELECT
    c.customer_id,
    c.name           AS customer_name,
    c.email,
    co.company_name,
    p.policy_id,
    p.coverage_amount,
    p.monthly_premium,
    cp.start_date,
    cp.status        AS assignment_status
FROM Customer c
JOIN Customer_Policy cp ON c.customer_id  = cp.customer_id
JOIN Policy p           ON cp.policy_id   = p.policy_id
JOIN Company co         ON p.company_id   = co.company_id
WHERE cp.status = 'active'
ORDER BY c.name;

-- 4.3  Total premium paid per customer
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(pay.payment_id)      AS total_payments,
    SUM(pay.amount_paid)       AS total_paid
FROM Customer c
JOIN Payment pay ON c.customer_id = pay.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_paid DESC;

-- 4.4  Revenue per insurance company
SELECT
    co.company_name,
    COUNT(DISTINCT cp.customer_id) AS customers_enrolled,
    COUNT(DISTINCT p.policy_id)    AS policies_offered,
    COALESCE(SUM(pay.amount_paid), 0) AS total_revenue
FROM Company co
JOIN Policy p           ON co.company_id = p.company_id
LEFT JOIN Customer_Policy cp ON p.policy_id  = cp.policy_id
LEFT JOIN Payment pay        ON p.policy_id  = pay.policy_id
GROUP BY co.company_id, co.company_name
ORDER BY total_revenue DESC;

-- 4.5  Upcoming payment dues (next 30 days)
SELECT
    pay.payment_id,
    c.name           AS customer_name,
    co.company_name,
    p.policy_id,
    pay.amount_paid,
    pay.due_date
FROM Payment pay
JOIN Customer c  ON pay.customer_id = c.customer_id
JOIN Policy p    ON pay.policy_id   = p.policy_id
JOIN Company co  ON p.company_id    = co.company_id
WHERE pay.due_date >= CURDATE()
  AND pay.due_date <= DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY pay.due_date ASC;

-- 4.6  Customers with multiple policies
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(cp.policy_id) AS number_of_policies
FROM Customer c
JOIN Customer_Policy cp ON c.customer_id = cp.customer_id
WHERE cp.status = 'active'
GROUP BY c.customer_id, c.name
HAVING COUNT(cp.policy_id) > 1
ORDER BY number_of_policies DESC;

-- 4.7  Policy coverage summary by company
SELECT
    co.company_name,
    COUNT(p.policy_id)       AS total_policies,
    MIN(p.coverage_amount)   AS min_coverage,
    MAX(p.coverage_amount)   AS max_coverage,
    AVG(p.monthly_premium)   AS avg_monthly_premium
FROM Company co
JOIN Policy p ON co.company_id = p.company_id
GROUP BY co.company_id, co.company_name
ORDER BY co.company_name;

-- 4.8  Payment history for a specific customer (e.g., Aarav Sharma, ID = 1)
SELECT
    pay.payment_id,
    co.company_name,
    p.policy_id,
    p.coverage_amount,
    pay.amount_paid,
    pay.payment_date,
    pay.due_date
FROM Payment pay
JOIN Policy p   ON pay.policy_id   = p.policy_id
JOIN Company co ON p.company_id    = co.company_id
WHERE pay.customer_id = 1
ORDER BY pay.payment_date DESC;

-- 4.9  Inactive / churned customers
SELECT
    customer_id, name, contact_number, email, monthly_income
FROM Customer
WHERE status = 'inactive';

-- 4.10 High-value customers (income > ₹90,000)
SELECT
    c.customer_id,
    c.name,
    c.monthly_income,
    COUNT(cp.policy_id) AS policies_held
FROM Customer c
LEFT JOIN Customer_Policy cp ON c.customer_id = cp.customer_id AND cp.status = 'active'
WHERE c.monthly_income > 90000
GROUP BY c.customer_id, c.name, c.monthly_income
ORDER BY c.monthly_income DESC;


-- ═══════════════════════════════════════════════════════════════════════
--  END OF SCRIPT
-- ═══════════════════════════════════════════════════════════════════════
