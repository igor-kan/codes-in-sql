BEGIN IMMEDIATE;
INSERT INTO rolling_turnover_window_d71_runs (ok, note) VALUES (1, 'tx_update');
UPDATE rolling_turnover_window_d71_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
