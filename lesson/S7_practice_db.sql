-- =====================================================================
--  Databases & SQL  |  BSc Data Science  |  emlyon business school & H.I.T.
--  Session 7 - Practice database for the worked examples and exercises
--
--  How to use (MySQL Workbench):
--    1. File > Open SQL Script...  and choose this file
--    2. Click the lightning icon (Execute all)            [Ctrl+Shift+Enter]
--    3. Refresh the SCHEMAS panel: you should see  s7_practice
--
--  Requires MySQL 8.0 or later (CTEs, window functions, REGEXP_REPLACE).
--  Check your version with:   SELECT VERSION();
--
--  The tables are deliberately "messy": extra spaces, mixed case,
--  'N/A' and 'NULL' typed as text, duplicates, prices stored as text,
--  dates stored as text, negative stock quantities, an orphan order...
--  Do NOT fix the data with UPDATE - we clean it with queries (DQL).
--  Re-running the script resets everything to the original state.
-- =====================================================================

DROP DATABASE IF EXISTS s7_practice;
CREATE DATABASE s7_practice
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;
USE s7_practice;

-- ---------------------------------------------------------------------
-- 1. customers_raw : customer records merged from two CRM exports
-- ---------------------------------------------------------------------
CREATE TABLE customers_raw (
  customer_id      INT          PRIMARY KEY,
  full_name        VARCHAR(60),
  email            VARCHAR(80),
  city             VARCHAR(40),
  phone            VARCHAR(25),
  signup_date      VARCHAR(20),   -- text! mostly DD/MM/YYYY
  last_login_unix  INT            -- Unix timestamp (seconds since 1970-01-01 UTC)
);

INSERT INTO customers_raw VALUES
(101, '  Li Wei',      'li.wei@hit.edu.cn',          'Harbin',   '+86 138 0000 1111', '05/01/2024', 1734686100),
(102, 'MARIE DUPONT',  'marie.dupont@em-lyon.com',   'Lyon',     '06-12-34-56-78',    '17/02/2024', 1730572800),
(103, 'zhang min',     'Zhang.Min@Example.com',      'harbin ',  '13900002222',       '29/02/2024', 1735596300),
(104, 'Tom Baker',     'tom.baker@example.com',      NULL,       NULL,                '11/03/2024', NULL),
(105, 'Anna Schmidt',  'anna.schmidt@example.de',    'N/A',      '+49 30 1234567',    '02/04/2024', 1720944000),
(106, 'Marie Dupont',  'MARIE.DUPONT@em-lyon.com ',  'Lyon',     '0612345678',        '20/04/2024', 1728649800),
(107, 'Chen Jie',      'chen.jie@hit.edu.cn',        '',         '138-0000-3333',     '08/05/2024', 1733384700),
(108, 'Omar Haddad',   NULL,                         'Paris',    '+33 6 98 76 54 32', '30/05/2024', 1725207600),
(109, 'zhang  min',    'zhang.min@example.com',      'Harbin',   '139 0000 2222',     '2024-06-14', 1735380000),
(110, 'Sofia Rossi',   'sofia.rossi@example.it',     'Milan',    'N/A',               '01/07/2024', 1724076600),
(111, 'Li Wei',        'li.wei@hit.edu.cn',          'Harbin',   '+86 138 0000 1111', '05/01/2024', 1717413060),
(112, 'Lucas Martin',  'lucas.martin@example.fr',    'NULL',     '0700000000',        '13/07/2024', 1735687800);

-- ---------------------------------------------------------------------
-- 2. orders : one row per order (customer 199 does not exist - orphan!)
-- ---------------------------------------------------------------------
CREATE TABLE orders (
  order_id     INT            PRIMARY KEY,
  customer_id  INT,
  order_date   DATE,
  amount       DECIMAL(10,2),
  status       VARCHAR(12)
);

INSERT INTO orders VALUES
( 1, 101, '2025-01-05',  250.00, 'completed'),
( 2, 102, '2025-01-12', 1200.00, 'completed'),
( 3, 103, '2025-01-20',   80.00, 'cancelled'),
( 4, 104, '2025-02-03',  450.00, 'completed'),
( 5, 102, '2025-02-14',  800.00, 'completed'),
( 6, 105, '2025-02-21',  300.00, 'completed'),
( 7, 107, '2025-03-02',  620.00, 'completed'),
( 8, 101, '2025-03-09',  150.00, 'refunded'),
( 9, 108, '2025-03-15',  900.00, 'completed'),
(10, 110, '2025-03-28',   75.50, 'completed'),
(11, 103, '2025-04-04',  410.00, 'completed'),
(12, 112, '2025-04-18',   95.00, 'completed'),
(13, 104, '2025-04-25',  380.00, 'completed'),
(14, 199, '2025-04-30',   60.00, 'completed');

-- ---------------------------------------------------------------------
-- 3. employees : used by the CTE examples (top earners, department averages)
-- ---------------------------------------------------------------------
CREATE TABLE employees (
  emp_id  INT          PRIMARY KEY,
  name    VARCHAR(40),
  dept    VARCHAR(20),
  salary  INT
);

INSERT INTO employees VALUES
(1, 'Wang Fang',     'Data',       180000),
(2, 'Claire Martin', 'Data',        95000),
(3, 'Liu Yang',      'Finance',    150000),
(4, 'Paul Girard',   'Finance',     88000),
(5, 'Zhao Lei',      'Marketing',  120000),
(6, 'Emma Laurent',  'Marketing',   72000),
(7, 'Sun Hui',       'Operations',  65000),
(8, 'Hugo Bernard',  'Operations',  70000);

-- ---------------------------------------------------------------------
-- 4. products_raw : product catalogue exported from a web shop
-- ---------------------------------------------------------------------
CREATE TABLE products_raw (
  product_code   VARCHAR(10)  PRIMARY KEY,
  product_name   VARCHAR(50),
  category_path  VARCHAR(60),   -- levels separated by |
  price_text     VARCHAR(15),   -- text! '$1,299.00', ' 45.5 ', 'N/A' ...
  stock_qty      INT,           -- negative values = data-entry errors
  weight_kg      DECIMAL(8,4)
);

INSERT INTO products_raw VALUES
('P-001', 'Wireless Mouse',              'Electronics|Accessories|Mice',   '$24.99',     120,  0.0856),
('P-002', 'Noise-Cancelling Headphones', 'Electronics|Audio|Headphones',   '$1,299.00',   15,  0.2540),
('P-003', 'Desk Lamp',                   'Home|Lighting',                  ' 45.5 ',      -8,  1.2049),
('P-004', 'Notebook A5',                 'Office|Paper',                   '3.20',       500,  0.3000),
('P-005', 'USB-C Cable 2m',              'Electronics|Accessories|Cables', 'N/A',        -30,  0.0451),
('P-006', 'Office Chair',                'Home|Furniture|Chairs',          '$189.00',      7, 12.6781),
('P-007', 'Water Bottle',                'Home|Kitchen',                   '$12',          0,  0.3549),
('P-008', 'Monitor 27 inch',             'Electronics|Displays',           '$2,049.90',    4,  6.4449);

-- ---------------------------------------------------------------------
-- Quick check: you should get 12 / 14 / 8 / 8
-- ---------------------------------------------------------------------
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw
UNION ALL SELECT 'orders',       COUNT(*) FROM orders
UNION ALL SELECT 'employees',    COUNT(*) FROM employees
UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw;
