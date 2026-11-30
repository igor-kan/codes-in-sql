CREATE INDEX IF NOT EXISTS idx_rle_gaps_islands_d63_runs_ok ON rle_gaps_islands_d63_runs(ok);
SELECT COUNT(*) AS run_count
FROM rle_gaps_islands_d63_runs
WHERE ok = 1;
