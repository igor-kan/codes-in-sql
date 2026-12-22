CREATE TEMP TABLE _device_uptime_availability_d72_prop(flag INTEGER);
CREATE TEMP TRIGGER _device_uptime_availability_d72_prop_trg BEFORE INSERT ON _device_uptime_availability_d72_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d72_uptime) = 2 AND (SELECT SUM(observed_minutes) FROM v_d72_uptime) = 9 AND (SELECT COUNT(*) FROM v_d72_uptime WHERE availability < 0 OR availability > 1) = 0 AND (SELECT COUNT(*) FROM v_d72_uptime WHERE down_minutes > observed_minutes) = 0) THEN RAISE(ABORT, 'property assertion failed for device_uptime_availability_d72') END; END;
INSERT INTO _device_uptime_availability_d72_prop VALUES (1);
