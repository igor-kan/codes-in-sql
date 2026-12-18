BEGIN IMMEDIATE;
INSERT INTO ab_conversion_uplift_d71_runs (ok, note) VALUES (1, 'tx_update');
UPDATE ab_conversion_uplift_d71_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
