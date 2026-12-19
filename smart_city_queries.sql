-- =====================================================
-- Smart City Management System - 15 SQL Queries (PostgreSQL)
-- Run each query separately to get one readable result per query
-- =====================================================

-- Q1. All incidents with district, department and citizen (INNER + LEFT JOIN)
SELECT i.incident_id,
       i.title,
       i.category,
       i.status,
       d.name AS district,
       dep.name AS department,
       c.first_name || ' ' || c.last_name AS reported_by
FROM incidents i
JOIN districts d ON i.district_id = d.district_id
LEFT JOIN departments dep ON i.department_id = dep.department_id
LEFT JOIN citizens c ON i.citizen_id = c.citizen_id
ORDER BY i.incident_id;

-- Q2. Number of incidents per district, including districts with none (LEFT JOIN, GROUP BY)
SELECT d.name AS district,
       COUNT(i.incident_id) AS total_incidents
FROM districts d
LEFT JOIN incidents i ON d.district_id = i.district_id
GROUP BY d.name
ORDER BY total_incidents DESC, d.name;

-- Q3. Average salary and headcount per department, only above 3800 (GROUP BY, HAVING)
SELECT dep.name AS department,
       COUNT(e.employee_id) AS employees,
       ROUND(AVG(e.salary), 2) AS avg_salary
FROM departments dep
JOIN employees e ON dep.department_id = e.department_id
GROUP BY dep.name
HAVING AVG(e.salary) > 3800
ORDER BY avg_salary DESC;

-- Q4. Min, max and average reading per sensor type (JOIN, group functions, ROUND)
SELECT s.sensor_type,
       r.unit,
       COUNT(*) AS readings,
       MIN(r.reading_value) AS min_value,
       MAX(r.reading_value) AS max_value,
       ROUND(AVG(r.reading_value), 1) AS avg_value
FROM sensors s
JOIN sensor_readings r ON s.sensor_id = r.sensor_id
GROUP BY s.sensor_type, r.unit
ORDER BY s.sensor_type;

-- Q5. Employees earning more than the company average (subquery)
SELECT e.first_name,
       e.last_name,
       e.job_title,
       dep.name AS department,
       e.salary
FROM employees e
JOIN departments dep ON e.department_id = dep.department_id
WHERE e.salary > (SELECT AVG(salary) FROM employees)
ORDER BY e.salary DESC;

-- Q6. Sensors that never had a maintenance task (subquery with NOT IN)
SELECT s.sensor_id,
       s.sensor_type,
       s.location,
       s.status
FROM sensors s
WHERE s.sensor_id NOT IN (SELECT sensor_id FROM maintenance_tasks)
ORDER BY s.sensor_id;

-- Q7. Total cost of completed maintenance per department (3 joins, SUM)
SELECT dep.name AS department,
       COUNT(t.task_id) AS completed_tasks,
       SUM(t.cost) AS total_cost
FROM maintenance_tasks t
JOIN employees e ON t.employee_id = e.employee_id
JOIN departments dep ON e.department_id = dep.department_id
WHERE t.status = 'done'
GROUP BY dep.name
ORDER BY total_cost DESC;

-- Q8. Unresolved incidents and how many days they have been open (date functions)
SELECT incident_id,
       title,
       severity,
       TO_CHAR(reported_on, 'DD Mon YYYY') AS reported_date,
       CURRENT_DATE - reported_on::DATE AS days_open
FROM incidents
WHERE status <> 'resolved'
ORDER BY days_open DESC;

-- Q9. Formatted citizen list (character functions, COALESCE)
SELECT INITCAP(first_name) || ' ' || UPPER(last_name) AS full_name,
       LOWER(email) AS email,
       SUBSTRING(email FROM POSITION('@' IN email) + 1) AS email_domain,
       LENGTH(email) AS email_length,
       COALESCE(phone, 'Not provided') AS phone
FROM citizens
ORDER BY last_name;

-- Q10. Average resolution time in hours per category (date arithmetic, aggregate)
SELECT category,
       COUNT(*) AS resolved_incidents,
       ROUND(EXTRACT(EPOCH FROM AVG(resolved_on - reported_on)) / 3600, 1) AS avg_hours_to_resolve
FROM incidents
WHERE status = 'resolved'
GROUP BY category
ORDER BY avg_hours_to_resolve DESC;

-- Q11. Population density per district (numeric functions)
SELECT name AS district,
       population,
       area_km2,
       ROUND(population / area_km2, 1) AS people_per_km2,
       CEIL(population / 1000.0) AS thousands_of_people
FROM districts
ORDER BY people_per_km2 DESC;

-- Q12. Directory of all people known by the system (UNION)
SELECT first_name || ' ' || last_name AS full_name,
       'Employee' AS role
FROM employees
UNION
SELECT first_name || ' ' || last_name,
       'Citizen'
FROM citizens
ORDER BY full_name;

-- Q13. Districts having both air quality sensors and pollution incidents (INTERSECT in a subquery)
SELECT name AS district
FROM districts
WHERE district_id IN (
    SELECT district_id FROM sensors WHERE sensor_type = 'air_quality'
    INTERSECT
    SELECT district_id FROM incidents WHERE category = 'pollution'
);

-- Q14. Maintenance summary for every sensor (LEFT JOIN, COUNT, SUM, MAX)
SELECT s.sensor_id,
       s.sensor_type,
       s.status,
       COUNT(t.task_id) AS tasks,
       COALESCE(SUM(t.cost), 0) AS total_cost,
       MAX(t.task_date) AS last_task_date
FROM sensors s
LEFT JOIN maintenance_tasks t ON s.sensor_id = t.sensor_id
GROUP BY s.sensor_id, s.sensor_type, s.status
ORDER BY total_cost DESC, s.sensor_id;

-- Q15. Incidents grouped by priority level (CASE expression, GROUP BY)
SELECT CASE
           WHEN severity >= 4 THEN 'High'
           WHEN severity = 3 THEN 'Medium'
           ELSE 'Low'
       END AS priority,
       COUNT(*) AS incidents,
       ROUND(AVG(severity), 1) AS avg_severity
FROM incidents
GROUP BY priority
ORDER BY avg_severity DESC;
