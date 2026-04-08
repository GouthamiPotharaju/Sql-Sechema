-- ============================================
-- Clinic Management System: Schema & Sample Data
-- ============================================

CREATE TABLE clinics (
    cid         VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city        VARCHAR(100),
    state       VARCHAR(100),
    country     VARCHAR(100)
);

CREATE TABLE customer (
    uid    VARCHAR(50) PRIMARY KEY,
    name   VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid          VARCHAR(50) PRIMARY KEY,
    uid          VARCHAR(50),
    cid          VARCHAR(50),
    amount       DECIMAL(12,2),
    datetime     DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    oid         VARCHAR(50) PRIMARY KEY,
    cid         VARCHAR(50),
    description VARCHAR(200),
    amount      DECIMAL(12,2),
    datetime    DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- ── Sample Data ──────────────────────────────

INSERT INTO clinics VALUES
('cnc-0100001', 'XYZ Clinic',   'lorem',    'ipsum',    'dolor'),
('cnc-0100002', 'Alpha Clinic', 'Mumbai',   'MH',       'India'),
('cnc-0100003', 'Beta Clinic',  'Delhi',    'DL',       'India'),
('cnc-0100004', 'Gamma Clinic', 'Chennai',  'TN',       'India'),
('cnc-0100005', 'Delta Clinic', 'Mumbai',   'MH',       'India');

INSERT INTO customer VALUES
('bk-09f3e-95hj', 'Jon Doe',    '97XXXXXXXX'),
('cust-aaa-001',  'Priya K',    '91XXXXXXXX'),
('cust-bbb-002',  'Ravi M',     '92XXXXXXXX'),
('cust-ccc-003',  'Sneha P',    '93XXXXXXXX'),
('cust-ddd-004',  'Arun T',     '94XXXXXXXX');

INSERT INTO clinic_sales VALUES
('ond-00100-00100','bk-09f3e-95hj','cnc-0100001', 24999, '2021-09-23 12:03:22','social'),
('ond-00100-00101','cust-aaa-001', 'cnc-0100001', 15000, '2021-09-24 10:00:00','organic'),
('ond-00100-00102','cust-bbb-002', 'cnc-0100002', 30000, '2021-10-05 11:00:00','paid'),
('ond-00100-00103','cust-ccc-003', 'cnc-0100002', 45000, '2021-10-10 14:00:00','social'),
('ond-00100-00104','cust-ddd-004', 'cnc-0100003', 20000, '2021-10-15 09:00:00','organic'),
('ond-00100-00105','cust-aaa-001', 'cnc-0100003', 35000, '2021-11-01 10:00:00','paid'),
('ond-00100-00106','bk-09f3e-95hj','cnc-0100004', 50000, '2021-11-05 12:00:00','social'),
('ond-00100-00107','cust-bbb-002', 'cnc-0100004', 12000, '2021-11-10 15:00:00','organic'),
('ond-00100-00108','cust-ccc-003', 'cnc-0100005', 18000, '2021-11-20 16:00:00','paid'),
('ond-00100-00109','cust-ddd-004', 'cnc-0100005',  9000, '2021-12-02 09:00:00','social'),
('ond-00100-00110','cust-aaa-001', 'cnc-0100001', 60000, '2021-12-15 11:00:00','organic'),
('ond-00100-00111','bk-09f3e-95hj','cnc-0100002', 25000, '2021-12-20 14:00:00','paid');

INSERT INTO expenses VALUES
('exp-0100-00100','cnc-0100001','first-aid supplies',    557, '2021-09-23 07:36:48'),
('exp-0100-00101','cnc-0100001','staff salaries',       8000, '2021-09-30 18:00:00'),
('exp-0100-00102','cnc-0100002','equipment maintenance',3000, '2021-10-05 10:00:00'),
('exp-0100-00103','cnc-0100002','utilities',            1500, '2021-10-12 09:00:00'),
('exp-0100-00104','cnc-0100003','staff salaries',      10000, '2021-10-31 18:00:00'),
('exp-0100-00105','cnc-0100003','medicines',            4000, '2021-11-03 08:00:00'),
('exp-0100-00106','cnc-0100004','staff salaries',      12000, '2021-11-07 18:00:00'),
('exp-0100-00107','cnc-0100004','marketing',            6000, '2021-11-15 10:00:00'),
('exp-0100-00108','cnc-0100005','rent',                 7000, '2021-11-20 09:00:00'),
('exp-0100-00109','cnc-0100005','utilities',            2000, '2021-12-01 09:00:00'),
('exp-0100-00110','cnc-0100001','marketing',            5000, '2021-12-10 10:00:00'),
('exp-0100-00111','cnc-0100002','staff salaries',       9000, '2021-12-18 18:00:00');
