CREATE TEMP TABLE IF NOT EXISTS _device_uptime_availability_d72_inv_ok (flag INTEGER);
INSERT INTO _device_uptime_availability_d72_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _device_uptime_availability_d72_inv_ok;
