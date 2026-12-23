BEGIN IMMEDIATE;
INSERT INTO rental_utilization_rate_d73_runs (ok, note) VALUES (1, 'tx_update');
UPDATE rental_utilization_rate_d73_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
