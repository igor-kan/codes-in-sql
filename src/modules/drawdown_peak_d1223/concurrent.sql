BEGIN IMMEDIATE;
INSERT INTO drawdown_peak_d1223_runs (ok, note) VALUES (1, 'tx_update');
UPDATE drawdown_peak_d1223_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
