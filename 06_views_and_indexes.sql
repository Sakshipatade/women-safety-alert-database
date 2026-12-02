USE women_safety_db;


-- View for joined emergency alert information
CREATE OR REPLACE VIEW emergency_alert_report AS
SELECT
    ea.alert_id,
    u.full_name,
    l.area_name,
    l.city,
    ea.alert_type,
    ea.alert_time,
    ea.status
FROM emergency_alerts AS ea
INNER JOIN users AS u ON ea.user_id = u.user_id
INNER JOIN locations AS l ON ea.location_id = l.location_id;

-- View for joined complaint information
CREATE OR REPLACE VIEW complaint_report AS
SELECT
    c.complaint_id,
    u.full_name,
    l.area_name,
    c.complaint_type,
    c.incident_date,
    c.status
FROM complaints AS c
INNER JOIN users AS u ON c.user_id = u.user_id
INNER JOIN locations AS l ON c.location_id = l.location_id;

-- Read from the views
SELECT * FROM emergency_alert_report;
SELECT * FROM complaint_report;

-- Indexes for frequently filtered columns.
-- InnoDB automatically creates supporting indexes for foreign keys when needed.
CREATE INDEX idx_alert_status ON emergency_alerts(status);
CREATE INDEX idx_complaint_status ON complaints(status);
CREATE INDEX idx_complaint_date ON complaints(incident_date);


-- Inspect indexes
SHOW INDEX FROM emergency_alerts;
SHOW INDEX FROM complaints;


-- Inspect query execution plans
EXPLAIN
SELECT *
FROM emergency_alerts
WHERE location_id = 1;


EXPLAIN
SELECT *
FROM complaints
WHERE status = 'Pending';
