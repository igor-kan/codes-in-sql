BEGIN IMMEDIATE;
INSERT INTO solar_capacity_factor_d73_runs (ok, note) VALUES (1, 'tx_update');
UPDATE solar_capacity_factor_d73_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
