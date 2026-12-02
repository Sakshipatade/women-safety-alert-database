USE women_safety_db;

-- Emergency alert report with user and location details
SELECT
    ea.alert_id,
    u.full_name,
    l.area_name,
    l.city,
    ea.alert_type,
    ea.description,
    ea.alert_time,
    ea.status
FROM emergency_alerts AS ea
INNER JOIN users AS u ON ea.user_id = u.user_id
INNER JOIN locations AS l ON ea.location_id = l.location_id;




-- Complaint report with user and location details
SELECT
    c.complaint_id,
    u.full_name,
    l.area_name,
    c.complaint_type,
    c.description,
    c.incident_date,
    c.status
FROM complaints AS c
INNER JOIN users AS u ON c.user_id = u.user_id
INNER JOIN locations AS l ON c.location_id = l.location_id;

-- Count alerts in each location, including locations with zero alerts
SELECT
    l.area_name,
    COUNT(ea.alert_id) AS total_alerts
FROM locations AS l
LEFT JOIN emergency_alerts AS ea ON l.location_id = ea.location_id
GROUP BY l.location_id, l.area_name
ORDER BY total_alerts DESC;

-- Count complaints by complaint type
SELECT
    complaint_type,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY complaint_type
ORDER BY total_complaints DESC;

-- Count complaints by status
SELECT
    status,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY status
ORDER BY total_complaints DESC;
