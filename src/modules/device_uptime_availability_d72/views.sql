CREATE VIEW v_d72_uptime AS SELECT device, COUNT(*) AS observed_minutes, SUM(CASE WHEN status = 'down' THEN 1 ELSE 0 END) AS down_minutes, ROUND(1.0 - (1.0 * SUM(CASE WHEN status = 'down' THEN 1 ELSE 0 END) / COUNT(*)), 4) AS availability, CASE WHEN (1.0 * SUM(CASE WHEN status = 'down' THEN 1 ELSE 0 END) / COUNT(*)) <= 0.01 THEN 1 ELSE 0 END AS sla_met
FROM d72_device_telemetry
GROUP BY device;
INSERT OR IGNORE INTO device_uptime_availability_d72_meta VALUES ('module', 'device_uptime_availability_d72');
