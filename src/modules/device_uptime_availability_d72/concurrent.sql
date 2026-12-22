BEGIN IMMEDIATE;
INSERT INTO device_uptime_availability_d72_runs (ok, note) VALUES (1, 'tx_update');
UPDATE device_uptime_availability_d72_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
