BEGIN IMMEDIATE;
INSERT INTO rfm_scoring_d1223_runs (ok, note) VALUES (1, 'tx_update');
UPDATE rfm_scoring_d1223_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
