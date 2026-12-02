-- Fictional sample data for demonstration.
-- Run once after 01_create_database.sql on a fresh database.

USE women_safety_db;

INSERT INTO users (user_id, full_name, email) VALUES
(1, 'Aarohi Sharma', 'aarohi@example.com'),
(2, 'Priya Deshmukh', 'priya@example.com'),
(3, 'Neha Patil', 'neha@example.com'),
(4, 'Ananya Kulkarni', 'ananya@example.com'),
(5, 'Riya Joshi', 'riya@example.com');



INSERT INTO locations (location_id, area_name, city, state) VALUES
(1, 'Kothrud', 'Pune', 'Maharashtra'),
(2, 'Hinjewadi', 'Pune', 'Maharashtra'),
(3, 'Shivajinagar', 'Pune', 'Maharashtra'),
(4, 'Baner', 'Pune', 'Maharashtra'),
(5, 'Wakad', 'Pune', 'Maharashtra');

INSERT INTO emergency_alerts
(alert_id, user_id, location_id, alert_type, description, status) VALUES
(1, 1, 1, 'Harassment', 'Reported harassment near a public area', 'Open'),
(2, 2, 2, 'Suspicious Activity', 'Reported suspicious activity', 'Resolved'),
(3, 3, 1, 'Emergency', 'Requested immediate assistance', 'Open'),
(4, 4, 3, 'Harassment', 'Reported harassment near a bus stop', 'In Progress'),
(5, 5, 4, 'Suspicious Activity', 'Reported suspicious activity in the area', 'Resolved'),
(6, 1, 5, 'Emergency', 'Requested emergency assistance', 'Open'),
(7, 2, 3, 'Harassment', 'Reported harassment in a public area', 'In Progress');

INSERT INTO complaints
(complaint_id, user_id, location_id, complaint_type, description, incident_date, status) VALUES
(1, 1, 1, 'Harassment', 'Reported a harassment incident', '2026-11-20', 'Pending'),
(2, 2, 2, 'Public Safety', 'Reported inadequate street lighting', '2026-11-21', 'Under Review'),
(3, 3, 1, 'Harassment', 'Reported an unsafe public area', '2026-11-22', 'Resolved'),
(4, 4, 3, 'Transport Safety', 'Reported a safety concern during travel', '2026-11-23', 'Pending'),
(5, 5, 4, 'Public Safety', 'Reported poor lighting in the area', '2026-11-24', 'Under Review'),
(6, 1, 5, 'Transport Safety', 'Reported a public transport safety concern', '2026-11-25', 'Resolved');
