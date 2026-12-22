CREATE INDEX IF NOT EXISTS idx_net_promoter_score_d72_runs_ok ON net_promoter_score_d72_runs(ok);
SELECT COUNT(*) AS run_count
FROM net_promoter_score_d72_runs
WHERE ok = 1;
