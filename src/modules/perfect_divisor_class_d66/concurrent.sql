BEGIN IMMEDIATE;
INSERT INTO perfect_divisor_class_d66_runs (ok, note) VALUES (1, 'tx_update');
UPDATE perfect_divisor_class_d66_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
