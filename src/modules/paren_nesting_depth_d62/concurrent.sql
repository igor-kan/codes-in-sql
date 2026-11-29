BEGIN IMMEDIATE;
INSERT INTO paren_nesting_depth_d62_runs (ok, note) VALUES (1, 'tx_update');
UPDATE paren_nesting_depth_d62_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
