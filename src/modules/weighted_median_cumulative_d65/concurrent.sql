BEGIN IMMEDIATE;
INSERT INTO weighted_median_cumulative_d65_runs (ok, note) VALUES (1, 'tx_update');
UPDATE weighted_median_cumulative_d65_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
