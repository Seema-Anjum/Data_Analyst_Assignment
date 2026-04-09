-- Users Table
CREATE TABLE users (
    user_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

-- Bookings Table
CREATE TABLE bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Items Table
CREATE TABLE items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT,
    item_rate REAL
);

-- Booking Commercials Table
CREATE TABLE booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity REAL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- Sample Data Inserts
INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn','Alice Johnson','9876543210','alice@gmail.com','221B Baker Street'),
('21wrcxuy-68erfn','Rahul Mehta','9988776655','rahul@hotmail.com','MG Road, Bengaluru'),
('21wrcxuy-69erfn','Sana Iqbal','9090909090','sana@mail.com','Old City, Hyderabad'),
('21wrcxuy-70erfn','Alice','900000001','alice@mail.com','Hyderabad'),
('21wrcxuy-71erfn','Bob','900000002','bob@mail.com','Bangalore'),
('21wrcxuy-72erfn','Charlie','900000003','charlie@mail.com','Chennai'),
('21wrcxuy-73erfn','Virat','900000301','virat@mail.com','Hyderabad'),
('21wrcxuy-74erfn','Sharma','930000002','sharma@mail.com','Bangalore'),
('21wrcxuy-75erfn','Tom','900005003','tom@mail.com','Delhi'),
('21wrcxuy-76erfn','Jerry','900023001','jerry@mail.com','Hyderabad');


INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 7:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-09f3e-96hk', '2025-01-06 10:30:00', 'rm-bhf10-aerjo', '21wrcxuy-68erfn'),
('bk-09f3e-97hl', '2025-01-07 14:45:00', 'rm-bhf11-aerjp', '21wrcxuy-69erfn'),
('bk-09f3e-98hm', '2021-11-02 09:15:00', 'rm-bhf12-aerjq', '21wrcxuy-70erfn'),
('bk-09f3e-99hn', '2021-11-05 16:20:00', 'rm-bhf13-aerjr', '21wrcxuy-71erfn'),
('bk-09f3e-9ahp', '2021-10-10 11:30:00', 'rm-bhf14-aerjs', '21wrcxuy-72erfn'),
('bk-09f3e-9bhr', '2021-11-12 13:45:00', 'rm-bhf15-aerjt', '21wrcxuy-73erfn'),
('bk-09f3e-9csr', '2021-10-15 09:00:00', 'rm-bhf16-aerju', '21wrcxuy-74erfn'),
('bk-09f3e-9dts', '2021-11-18 14:30:00', 'rm-bhf17-aerjv', '21wrcxuy-75erfn'),
('bk-09f3e-9etu', '2021-11-20 16:45:00', 'rm-bhf18-aerjw', '21wrcxuy-76erfn');



INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity)
VALUES
('q34r-3q4o8-q34u','bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q3o4-ahf32-o2u4', 'bk-09f3e-96hk', 'bl-0a87y-q341', '2021-10-05 10:30:00', 'itm-a9e9-q8fv', 1),
('134lr-oyfo8-3qk4', 'bk-09f3e-97hl', 'bl-0a87y-q342', '2021-11-10 14:45:00', 'itm-a9ea-q8fw', 3),
('34qj-k3q4h-q34k', 'bk-09f3e-98hm', 'bl-0a87y-q343', '2021-11-12 13:45:00', 'itm-a9eb-q8fx', 0.5),
('144lr-oyfo8-3qk4', 'bk-09f3e-99hn', 'bl-0a87y-q344', '2021-11-15 09:00:00', 'itm-a9ec-q8fy', 2),
('155ms-pzg43-r4l5', 'bk-09f3e-9ahp', 'bl-0a87y-q345', '2021-10-18 14:30:00', 'itm-a9ed-q8fz', 2),
('166ns-qa h-4m6n', 'bk-09f3e-9bhr', 'bl-0a87y-q346', '2021-11-20 16:45:00', 'itm-a9ee-q8g0', 1),
('177ot-rbi54-s5m6', 'bk-09f3e-9csr', 'bl-0a87y-q347', '2021-10-22 09:00:00', 'itm-a9ef-q8g1', 4),
('188pu-scj65-t6n7', 'bk-09f3e-9dts', 'bl-0a87y-q348', '2021-11-25 14:30:00', 'itm-a9eg-q8g2', 3),
('199qv-tdk76-u7o8', 'bk-09f3e-9etu', 'bl-0a87y-q349', '2021-11-28 16:45:00', 'itm-a9eh-q8g3', 2);


INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Table', 4000),
('itm-a9e9-q8fv', 'pan', 700),
('itm-a9ea-q8fw', 'Coffee', 300),
('itm-a9eb-q8fx', 'Chips', 120),
('itm-a9ec-q8fy', 'Juice', 70),
('itm-a9ed-q8fz', 'Tea', 50),
('itm-a9ee-q8g0', 'decorative_item', 1500),
('itm-a9ef-q8g1', 'Chair', 2000),
('itm-a9eg-q8g2', 'Ice Cream', 300),
('itm-a9eh-q8g3', 'Pizza', 500);     
