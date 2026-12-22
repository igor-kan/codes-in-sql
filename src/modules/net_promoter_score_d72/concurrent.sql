BEGIN IMMEDIATE;
INSERT INTO net_promoter_score_d72_runs (ok, note) VALUES (1, 'tx_update');
UPDATE net_promoter_score_d72_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
