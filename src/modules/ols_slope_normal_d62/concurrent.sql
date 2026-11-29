BEGIN IMMEDIATE;
INSERT INTO ols_slope_normal_d62_runs (ok, note) VALUES (1, 'tx_update');
UPDATE ols_slope_normal_d62_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
