BEGIN IMMEDIATE;
INSERT INTO interval_merge_overlap_d66_runs (ok, note) VALUES (1, 'tx_update');
UPDATE interval_merge_overlap_d66_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
