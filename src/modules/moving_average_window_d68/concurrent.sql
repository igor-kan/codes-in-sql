BEGIN IMMEDIATE;
INSERT INTO moving_average_window_d68_runs (ok, note) VALUES (1, 'tx_update');
UPDATE moving_average_window_d68_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
