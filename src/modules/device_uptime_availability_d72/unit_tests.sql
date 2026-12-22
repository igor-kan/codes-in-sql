INSERT INTO d72_device_telemetry VALUES ('edge-a', 1, 'up'), ('edge-a', 2, 'up'), ('edge-a', 3, 'down'), ('edge-a', 4, 'up'), ('edge-b', 1, 'up'), ('edge-b', 2, 'up'), ('edge-b', 3, 'up'), ('edge-b', 4, 'up'), ('edge-b', 5, 'up');
CREATE TEMP TABLE _device_uptime_availability_d72_chk(flag INTEGER);
CREATE TEMP TRIGGER _device_uptime_availability_d72_chk_trg BEFORE INSERT ON _device_uptime_availability_d72_chk
BEGIN SELECT CASE WHEN NOT ((SELECT availability FROM v_d72_uptime WHERE device = 'edge-a') = 0.75 AND (SELECT down_minutes FROM v_d72_uptime WHERE device = 'edge-a') = 1 AND (SELECT sla_met FROM v_d72_uptime WHERE device = 'edge-a') = 0 AND (SELECT availability FROM v_d72_uptime WHERE device = 'edge-b') = 1.0 AND (SELECT sla_met FROM v_d72_uptime WHERE device = 'edge-b') = 1) THEN RAISE(ABORT, 'unit assertion failed for device_uptime_availability_d72') END; END;
INSERT INTO _device_uptime_availability_d72_chk VALUES (1);
