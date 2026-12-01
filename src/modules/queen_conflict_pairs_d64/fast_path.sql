CREATE INDEX IF NOT EXISTS idx_queen_conflict_pairs_d64_runs_ok ON queen_conflict_pairs_d64_runs(ok);
SELECT COUNT(*) AS run_count
FROM queen_conflict_pairs_d64_runs
WHERE ok = 1;
