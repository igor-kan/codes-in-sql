BEGIN IMMEDIATE;
INSERT INTO straight_line_depreciation_d69_runs (ok, note) VALUES (1, 'tx_update');
UPDATE straight_line_depreciation_d69_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
