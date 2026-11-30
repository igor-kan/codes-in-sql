INSERT INTO spearman_rank_corr_d63_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM spearman_rank_corr_d63_runs
WHERE ok = 1;
