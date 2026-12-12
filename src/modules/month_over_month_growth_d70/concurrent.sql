BEGIN IMMEDIATE;
INSERT INTO month_over_month_growth_d70_runs (ok, note) VALUES (1, 'tx_update');
UPDATE month_over_month_growth_d70_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
