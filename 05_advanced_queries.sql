USE women_safety_db;

-- Locations with more than one reported alert
SELECT
    l.area_name,
    COUNT(ea.alert_id) AS total_alerts
FROM locations AS l
INNER JOIN emergency_alerts AS ea ON l.location_id = ea.location_id
GROUP BY l.location_id, l.area_name
HAVING COUNT(ea.alert_id) > 1
ORDER BY total_alerts DESC;


-- Locations with an alert count above the average across locations that have alerts
SELECT
    l.area_name,
    COUNT(ea.alert_id) AS total_alerts
FROM locations AS l
INNER JOIN emergency_alerts AS ea ON l.location_id = ea.location_id
GROUP BY l.location_id, l.area_name
HAVING COUNT(ea.alert_id) > (
    SELECT AVG(alert_count)
    FROM (
        SELECT COUNT(*) AS alert_count
        FROM emergency_alerts
        GROUP BY location_id
    ) AS area_counts
);

-- Categorize alerts based on their current status
SELECT
    alert_id,
    alert_type,
    status,
    CASE
        WHEN status = 'Open' THEN 'Requires Attention'
        WHEN status = 'In Progress' THEN 'Being Handled'
        WHEN status = 'Resolved' THEN 'Closed'
        ELSE 'Unknown'
    END AS status_category
FROM emergency_alerts;

-- Complaints reported during November 2026
SELECT *
FROM complaints
WHERE incident_date >= '2026-11-01'
  AND incident_date < '2026-12-01';
