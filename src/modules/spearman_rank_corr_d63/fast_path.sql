CREATE INDEX IF NOT EXISTS idx_spearman_rank_corr_d63_runs_ok ON spearman_rank_corr_d63_runs(ok);
SELECT COUNT(*) AS run_count
FROM spearman_rank_corr_d63_runs
WHERE ok = 1;
