BEGIN IMMEDIATE;
INSERT INTO clinic_no_show_rate_d73_runs (ok, note) VALUES (1, 'tx_update');
UPDATE clinic_no_show_rate_d73_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
