
--- clinics table 
CREATE TABLE clinics (
    cid TEXT PRIMARY KEY,
    clinic_name TEXT NOT NULL,
    city TEXT,
    state TEXT,
    country TEXT
);

-- customer table 
CREATE TABLE customer (
    uid TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    mobile TEXT
);

-- clinic_sales 
CREATE TABLE clinic_sales (
    oid TEXT PRIMARY KEY,
    uid TEXT,
    cid TEXT,
    amount INTEGER,
    datetime TEXT,
    sales_channel TEXT,
    FOREIGN KEY (cid) REFERENCES clinics(cid),
    FOREIGN KEY (uid) REFERENCES customer(uid)
);

-- expenses table 
CREATE TABLE expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT,
    description TEXT,
    amount INTEGER,
    datetime TEXT,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
)

-- sample data inserts
INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'HealthFirst Clinic', 'New York', 'NY', 'USA'),
('cnc-0100002', 'WellCare Medical Center', 'Los Angeles', 'CA', 'USA'),
('cnc-0100003', 'MediTrust Hospital', 'Chicago', 'IL', 'USA'),
('cnc-0100004', 'CarePlus Clinic', 'Houston', 'TX', 'USA'),
('cnc-0100005', 'Family Health Clinic', 'Phoenix', 'AZ', 'USA');

INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Alice Johnson', '9876543210'),
('bk-09f3e-96hk', 'Rahul Mehta', '9988776655'),
('bk-09f3e-97hl', 'Sana Iqbal', '9090909090'),
('bk-09f3e-98hm', 'Alice Smith', '900000001'),
('bk-09f3e-99hn', 'Bob Brown', '900000002');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2024-01-15 10:00:00', 'Online'),
('ord-00100-00101', 'bk-09f3e-96hk', 'cnc-0100002', 15000, '2024-01-16 11:30:00', 'In-Person'),
('ord-00100-00102', 'bk-09f3e-97hl', 'cnc-0100003', 30000, '2024-01-17 14:45:00', 'Online'),
('ord-00100-00103', 'bk-09f3e-98hm', 'cnc-0100004', 25000, '2024-01-18 09:15:00', 'In-Person'),
('ord-00100-00104', 'bk-09f3e-99hn', 'cnc-0100005', 18000, '2024-01-19 16:20:00', 'Online');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-00100-00100', 'cnc-0100001', 'Medical Supplies', 5000, '2024-01-10 08:00:00'),
('exp-00100-00101', 'cnc-0100002', 'Staff Salaries', 12000, '2024-01-11 09:30:00'),
('exp-00100-00102', 'cnc-0100003', 'Equipment Maintenance', 3000, '2024-01-12 13:45:00'),
('exp-00100-00103', 'cnc-0100004', 'Utility Bills', 2000, '2024-01-13 10:15:00'),
('exp-00100-00104', 'cnc-0100005', 'Marketing Expenses', 4000, '2024-01-14 15:20:00');