USE women_safety_db;

-- View all records
SELECT * FROM users;
SELECT * FROM locations;
SELECT * FROM emergency_alerts;
SELECT * FROM complaints;

-- Filter emergency alerts by status
SELECT *
FROM emergency_alerts
WHERE status = 'Open';



-- Find unresolved alerts
SELECT alert_id, user_id, location_id, alert_type, status
FROM emergency_alerts
WHERE status IN ('Open', 'In Progress');

-- Find pending complaints
SELECT complaint_id, complaint_type, incident_date, status
FROM complaints
WHERE status = 'Pending';

-- Sort alerts from newest to oldest
SELECT *
FROM emergency_alerts
ORDER BY alert_time DESC;

-- Count alerts by status
SELECT status, COUNT(*) AS total_alerts
FROM emergency_alerts
GROUP BY status
ORDER BY total_alerts DESC;
