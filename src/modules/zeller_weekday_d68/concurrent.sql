BEGIN IMMEDIATE;
INSERT INTO zeller_weekday_d68_runs (ok, note) VALUES (1, 'tx_update');
UPDATE zeller_weekday_d68_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
