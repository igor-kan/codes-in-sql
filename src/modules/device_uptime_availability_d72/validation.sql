INSERT INTO device_uptime_availability_d72_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM device_uptime_availability_d72_runs
WHERE ok = 1;
