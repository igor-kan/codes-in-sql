BEGIN IMMEDIATE;
INSERT INTO control_chart_moving_range_d63_runs (ok, note) VALUES (1, 'tx_update');
UPDATE control_chart_moving_range_d63_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
