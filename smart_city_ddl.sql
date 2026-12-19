-- =====================================================
-- Smart City Management System - DDL (PostgreSQL)
-- CMPE343 - Term Project Fall 2026-2027
-- =====================================================

-- Cleanup (allows the script to be re-run)
DROP TABLE IF EXISTS maintenance_tasks CASCADE;
DROP TABLE IF EXISTS incidents CASCADE;
DROP TABLE IF EXISTS sensor_readings CASCADE;
DROP TABLE IF EXISTS sensors CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS citizens CASCADE;
DROP TABLE IF EXISTS districts CASCADE;

-- 1. DISTRICTS
CREATE TABLE districts (
    district_id   SERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL UNIQUE,
    area_km2      NUMERIC(8,2) NOT NULL CHECK (area_km2 > 0),
    population    INTEGER DEFAULT 0 CHECK (population >= 0)
);

-- 2. CITIZENS
CREATE TABLE citizens (
    citizen_id    SERIAL PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    phone         VARCHAR(20),
    birth_date    DATE NOT NULL CHECK (birth_date < CURRENT_DATE),
    registered_on DATE NOT NULL DEFAULT CURRENT_DATE,
    district_id   INTEGER NOT NULL,
    CONSTRAINT fk_citizen_district FOREIGN KEY (district_id)
        REFERENCES districts(district_id) ON DELETE RESTRICT
);

-- 3. DEPARTMENTS
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL UNIQUE,
    budget        NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (budget >= 0)
);

-- 4. EMPLOYEES
CREATE TABLE employees (
    employee_id   SERIAL PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    job_title     VARCHAR(80) NOT NULL,
    salary        NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    hire_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER NOT NULL,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id)
        REFERENCES departments(department_id) ON DELETE RESTRICT
);

-- 5. SENSORS
CREATE TABLE sensors (
    sensor_id    SERIAL PRIMARY KEY,
    sensor_type  VARCHAR(30) NOT NULL
        CHECK (sensor_type IN ('traffic','air_quality','lighting','noise','waste')),
    location     VARCHAR(150),
    install_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status       VARCHAR(15) NOT NULL DEFAULT 'active'
        CHECK (status IN ('active','inactive','faulty')),
    district_id  INTEGER NOT NULL,
    CONSTRAINT fk_sensor_district FOREIGN KEY (district_id)
        REFERENCES districts(district_id) ON DELETE RESTRICT
);

-- 6. SENSOR_READINGS
CREATE TABLE sensor_readings (
    reading_id    BIGSERIAL PRIMARY KEY,
    sensor_id     INTEGER NOT NULL,
    reading_value NUMERIC(10,2) NOT NULL,
    unit          VARCHAR(20) NOT NULL,
    recorded_at   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reading_sensor FOREIGN KEY (sensor_id)
        REFERENCES sensors(sensor_id) ON DELETE CASCADE
);

-- 7. INCIDENTS
CREATE TABLE incidents (
    incident_id   SERIAL PRIMARY KEY,
    title         VARCHAR(150) NOT NULL,
    description   TEXT,
    category      VARCHAR(30) NOT NULL
        CHECK (category IN ('traffic','pollution','lighting','waste','noise','other')),
    severity      INTEGER NOT NULL DEFAULT 1 CHECK (severity BETWEEN 1 AND 5),
    status        VARCHAR(15) NOT NULL DEFAULT 'open'
        CHECK (status IN ('open','in_progress','resolved')),
    reported_on   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_on   TIMESTAMP,
    citizen_id    INTEGER,
    district_id   INTEGER NOT NULL,
    department_id INTEGER,
    CONSTRAINT chk_resolved_after_reported
        CHECK (resolved_on IS NULL OR resolved_on >= reported_on),
    CONSTRAINT fk_incident_citizen FOREIGN KEY (citizen_id)
        REFERENCES citizens(citizen_id) ON DELETE SET NULL,
    CONSTRAINT fk_incident_district FOREIGN KEY (district_id)
        REFERENCES districts(district_id) ON DELETE RESTRICT,
    CONSTRAINT fk_incident_department FOREIGN KEY (department_id)
        REFERENCES departments(department_id) ON DELETE SET NULL
);

-- 8. MAINTENANCE_TASKS
CREATE TABLE maintenance_tasks (
    task_id     SERIAL PRIMARY KEY,
    sensor_id   INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    task_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    description VARCHAR(200),
    cost        NUMERIC(8,2) NOT NULL DEFAULT 0 CHECK (cost >= 0),
    status      VARCHAR(15) NOT NULL DEFAULT 'planned'
        CHECK (status IN ('planned','done','cancelled')),
    CONSTRAINT fk_task_sensor FOREIGN KEY (sensor_id)
        REFERENCES sensors(sensor_id) ON DELETE CASCADE,
    CONSTRAINT fk_task_employee FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id) ON DELETE RESTRICT
);
