BEGIN IMMEDIATE;
INSERT INTO spearman_rank_corr_d63_runs (ok, note) VALUES (1, 'tx_update');
UPDATE spearman_rank_corr_d63_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
