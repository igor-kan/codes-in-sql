BEGIN IMMEDIATE;
INSERT INTO median_window_d1223_runs (ok, note) VALUES (1, 'tx_update');
UPDATE median_window_d1223_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
