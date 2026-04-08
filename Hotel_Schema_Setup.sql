-- ============================================
-- Hotel Management System: Schema & Sample Data
-- ============================================

CREATE TABLE users (
    user_id       VARCHAR(50) PRIMARY KEY,
    name          VARCHAR(100),
    phone_number  VARCHAR(20),
    mail_id       VARCHAR(100),
    billing_address VARCHAR(200)
);

CREATE TABLE bookings (
    booking_id    VARCHAR(50) PRIMARY KEY,
    booking_date  DATETIME,
    room_no       VARCHAR(20),
    user_id       VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id       VARCHAR(50) PRIMARY KEY,
    item_name     VARCHAR(100),
    item_rate     DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    id            VARCHAR(50) PRIMARY KEY,
    booking_id    VARCHAR(50),
    bill_id       VARCHAR(50),
    bill_date     DATETIME,
    item_id       VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id)    REFERENCES items(item_id)
);

-- ── Sample Data ──────────────────────────────

INSERT INTO users VALUES
('21wrcxuy-67erfn', 'John Doe',  '97XXXXXXXX', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('usr-aaa111',      'Alice Smith','91XXXXXXXX', 'alice@example.com',    '1, Main St, Delhi'),
('usr-bbb222',      'Bob Jones',  '92XXXXXXXX', 'bob@example.com',      '2, Park Ave, Mumbai');

INSERT INTO items VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8','Mix Veg',      89),
('itm-w978-23u4', 'Butter Naan',  35),
('itm-zz99-0001', 'Dal Fry',      75),
('itm-zz99-0002', 'Paneer Tikka', 150);

INSERT INTO bookings VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-q034-q4o',   '2021-10-05 14:20:00', 'rm-abc1-0001',  'usr-aaa111'),
('bk-q034-q4p',   '2021-10-18 09:00:00', 'rm-abc1-0002',  'usr-bbb222'),
('bk-nov-0001',   '2021-11-03 10:00:00', 'rm-abc1-0003',  '21wrcxuy-67erfn'),
('bk-nov-0002',   '2021-11-15 12:00:00', 'rm-abc1-0004',  'usr-aaa111'),
('bk-nov-0003',   '2021-11-20 16:00:00', 'rm-abc1-0005',  'usr-bbb222');

INSERT INTO booking_commercials VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu',  3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4','bk-q034-q4o',   'bl-34qhd-r7h8', '2021-10-05 12:05:37', 'itm-w978-23u4',  0.5),
('bc-oct-0002',     'bk-q034-q4o',   'bl-34qhd-r7h8', '2021-10-05 12:05:37', 'itm-zz99-0001',  10),
('bc-oct-0003',     'bk-q034-q4p',   'bl-oct-b002',   '2021-10-18 13:00:00', 'itm-zz99-0002',  5),
('bc-oct-0004',     'bk-q034-q4p',   'bl-oct-b002',   '2021-10-18 13:00:00', 'itm-a9e8-q8fu',  20),
('bc-nov-0001',     'bk-nov-0001',   'bl-nov-b001',   '2021-11-03 11:00:00', 'itm-zz99-0002',  3),
('bc-nov-0002',     'bk-nov-0001',   'bl-nov-b001',   '2021-11-03 11:00:00', 'itm-a07vh-aer8', 5),
('bc-nov-0003',     'bk-nov-0002',   'bl-nov-b002',   '2021-11-15 13:00:00', 'itm-w978-23u4',  8),
('bc-nov-0004',     'bk-nov-0002',   'bl-nov-b002',   '2021-11-15 13:00:00', 'itm-zz99-0001',  4),
('bc-nov-0005',     'bk-nov-0003',   'bl-nov-b003',   '2021-11-20 17:00:00', 'itm-zz99-0002',  10),
('bc-nov-0006',     'bk-nov-0003',   'bl-nov-b003',   '2021-11-20 17:00:00', 'itm-a9e8-q8fu',  12);
