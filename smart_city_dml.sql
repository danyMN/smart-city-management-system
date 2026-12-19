-- =====================================================
-- Smart City Management System - DML (PostgreSQL)
-- Run ONLY ONCE, right after the DDL
-- (tables must be empty so that ids start at 1)
-- =====================================================

-- ---------- INSERT ----------

-- 1. DISTRICTS
INSERT INTO districts (name, area_km2, population) VALUES
('Downtown',         12.50, 85000),
('Riverside',        18.30, 42000),
('Northgate',        25.10, 31000),
('Old Town',          6.80, 27000),
('University Hills', 14.20, 38000),
('Harbor Park',      20.00, 19000);

-- 2. DEPARTMENTS
INSERT INTO departments (name, budget) VALUES
('Transport',           1500000.00),
('Environment',          900000.00),
('Public Works',        1200000.00),
('IT and Smart Systems', 800000.00),
('Waste Management',     600000.00);

-- 3. EMPLOYEES
INSERT INTO employees (first_name, last_name, job_title, salary, hire_date, department_id) VALUES
('Ali',    'Yilmaz',   'Traffic Engineer',        4200.00, '2019-03-15', 1),
('Elif',   'Demir',    'Transport Planner',       3900.00, '2021-06-01', 1),
('Mehmet', 'Kaya',     'Environmental Analyst',   4100.00, '2020-09-10', 2),
('Ayse',   'Celik',    'Air Quality Specialist',  4400.00, '2018-01-22', 2),
('Can',    'Ozturk',   'Civil Technician',        3500.00, '2022-02-14', 3),
('Zeynep', 'Arslan',   'Lighting Supervisor',     3800.00, '2017-11-05', 3),
('Burak',  'Sahin',    'Network Engineer',        5000.00, '2020-04-18', 4),
('Selin',  'Aydin',    'Data Analyst',            4800.00, '2023-01-09', 4),
('Emre',   'Polat',    'Collection Coordinator',  3300.00, '2021-08-30', 5),
('Deniz',  'Koc',      'Waste Inspector',         3200.00, '2024-05-12', 5);

-- 4. CITIZENS
INSERT INTO citizens (first_name, last_name, email, phone, birth_date, registered_on, district_id) VALUES
('Ahmet',  'Yildiz',  'ahmet.yildiz@mail.com',  '0533 111 2233', '1985-04-12', '2023-01-10', 1),
('Fatma',  'Korkmaz', 'fatma.korkmaz@mail.com', '0533 222 3344', '1992-09-30', '2023-02-14', 2),
('Murat',  'Eren',    'murat.eren@mail.com',    '0533 333 4455', '1978-12-05', '2023-03-20', 3),
('Sibel',  'Gunes',   'sibel.gunes@mail.com',   '0533 444 5566', '2001-07-18', '2024-01-05', 5),
('Hakan',  'Tas',     'hakan.tas@mail.com',     '0533 555 6677', '1969-02-27', '2022-11-11', 4),
('Gul',    'Bulut',   'gul.bulut@mail.com',     NULL,            '1995-06-09', '2024-03-02', 1),
('Okan',   'Acar',    'okan.acar@mail.com',     '0533 777 8899', '1988-10-21', '2023-07-17', 6),
('Burcu',  'Cetin',   'burcu.cetin@mail.com',   '0533 888 9900', '2003-03-14', '2024-09-01', 5),
('Kemal',  'Sezer',   'kemal.sezer@mail.com',   '0533 999 0011', '1975-08-02', '2022-05-23', 2),
('Naz',    'Dogan',   'naz.dogan@mail.com',     '0533 101 2020', '1999-11-25', '2025-02-08', 1);

-- 5. SENSORS
INSERT INTO sensors (sensor_type, location, install_date, status, district_id) VALUES
('traffic',     'Main Street and 5th Avenue', '2022-05-10', 'active',   1),
('traffic',     'Bridge Road',                '2022-06-20', 'active',   2),
('air_quality', 'City Hall Square',           '2023-01-15', 'active',   1),
('air_quality', 'Port Entrance',              '2023-03-01', 'active',   6),
('lighting',    'Market Street',              '2021-09-12', 'active',   4),
('lighting',    'North Avenue',               '2021-10-03', 'inactive', 3),
('noise',       'Campus Gate',                '2024-02-18', 'active',   5),
('noise',       'Nightlife District',         '2024-04-07', 'active',   1),
('waste',       'Park Bin Cluster',           '2023-08-22', 'active',   2),
('waste',       'Central Market',             '2023-09-30', 'faulty',   4);

-- 6. SENSOR_READINGS
INSERT INTO sensor_readings (sensor_id, reading_value, unit, recorded_at) VALUES
(1,  420.00, 'vehicles/h', '2026-10-15 08:00:00'),
(1,  980.00, 'vehicles/h', '2026-12-10 08:00:00'),
(1,  760.00, 'vehicles/h', '2026-12-10 12:00:00'),
(2,  310.00, 'vehicles/h', '2026-12-10 08:00:00'),
(2,  540.00, 'vehicles/h', '2026-12-11 18:00:00'),
(3,   62.00, 'AQI',        '2026-12-10 09:00:00'),
(3,   88.00, 'AQI',        '2026-12-12 09:00:00'),
(3,  105.00, 'AQI',        '2026-12-14 09:00:00'),
(4,   74.00, 'AQI',        '2026-12-11 09:00:00'),
(4,   91.00, 'AQI',        '2026-12-13 09:00:00'),
(5,  210.00, 'lux',        '2026-12-10 20:00:00'),
(5,  195.00, 'lux',        '2026-12-11 20:00:00'),
(6,   12.00, 'lux',        '2026-12-10 20:00:00'),
(7,   55.00, 'dB',         '2026-12-10 14:00:00'),
(7,   61.50, 'dB',         '2026-12-12 14:00:00'),
(8,   78.00, 'dB',         '2026-12-12 23:00:00'),
(8,   84.50, 'dB',         '2026-12-13 23:30:00'),
(9,   45.00, '% full',     '2026-12-11 07:00:00'),
(9,   82.00, '% full',     '2026-12-14 07:00:00'),
(10,  97.00, '% full',     '2026-12-12 07:00:00');

-- 7. INCIDENTS
INSERT INTO incidents (title, description, category, severity, status, reported_on, resolved_on, citizen_id, district_id, department_id) VALUES
('Heavy traffic jam',      'Long queue at Main Street every morning',  'traffic',   3, 'resolved',    '2026-11-20 08:30:00', '2026-11-22 10:00:00', 1,  1, 1),
('Broken street light',    'Three lights out on North Avenue',         'lighting',  2, 'in_progress', '2026-12-01 19:00:00', NULL,                  3,  3, 3),
('Bad air smell',          'Strong smell near the port',               'pollution', 4, 'open',        '2026-12-05 07:45:00', NULL,                  7,  6, 2),
('Overflowing bins',       'Bins full at Central Market',              'waste',     3, 'in_progress', '2026-12-08 09:15:00', NULL,                  5,  4, 5),
('Loud night noise',       'Music until 4 am in the nightlife area',   'noise',     2, 'resolved',    '2026-11-28 23:50:00', '2026-11-29 12:00:00', 6,  1, 2),
('Pothole on bridge road', 'Deep pothole near the bridge',             'traffic',   4, 'open',        '2026-12-12 14:20:00', NULL,                  2,  2, 3),
('Air pollution peak',     'Smog during the afternoon',                'pollution', 5, 'open',        '2026-12-14 15:00:00', NULL,                  1,  1, 2),
('Dark crossing',          'Pedestrian crossing without light',        'lighting',  3, 'resolved',    '2026-11-15 18:30:00', '2026-11-18 09:00:00', 4,  5, 3),
('Illegal dumping',        'Waste left behind the park',               'waste',     2, 'open',        '2026-12-15 10:10:00', NULL,                  9,  2, 5),
('Sensor display error',   'Public screen shows wrong data',           'other',     1, 'in_progress', '2026-12-16 11:00:00', NULL,                  10, 1, 4);

-- 8. MAINTENANCE_TASKS
INSERT INTO maintenance_tasks (sensor_id, employee_id, task_date, description, cost, status) VALUES
(6,  6, '2026-12-02', 'Replace faulty lamp driver',     120.00, 'done'),
(10, 8, '2026-12-13', 'Repair fill-level probe',         85.50, 'planned'),
(3,  4, '2026-11-25', 'Calibrate air quality sensor',    60.00, 'done'),
(1,  7, '2026-11-10', 'Update traffic sensor firmware',   0.00, 'done'),
(8,  3, '2026-12-05', 'Replace noise microphone',       150.00, 'done'),
(9,  9, '2026-12-18', 'Clean sensor housing',            25.00, 'planned'),
(5,  6, '2026-12-20', 'Check street light wiring',       90.00, 'planned'),
(2,  7, '2026-10-30', 'Replace network cable',           40.00, 'cancelled');

-- ---------- UPDATE ----------

-- The market waste sensor has been repaired
UPDATE sensors
SET status = 'active'
WHERE sensor_id = 10;

-- 5% raise for the IT department
UPDATE employees
SET salary = salary * 1.05
WHERE department_id = 4;

-- The overflowing bins incident is resolved
UPDATE incidents
SET status = 'resolved',
    resolved_on = '2026-12-17 16:00:00'
WHERE incident_id = 4;

-- A citizen moves to another district
UPDATE citizens
SET district_id = 3
WHERE citizen_id = 9;

-- ---------- DELETE ----------

-- Delete cancelled maintenance tasks
DELETE FROM maintenance_tasks
WHERE status = 'cancelled';

-- Delete old readings (before November 2026)
DELETE FROM sensor_readings
WHERE recorded_at < '2026-11-01';

-- ---------- Verification ----------
SELECT * FROM districts;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM citizens;
SELECT * FROM sensors;
SELECT * FROM sensor_readings;
SELECT * FROM incidents;
SELECT * FROM maintenance_tasks;
