CREATE INDEX IF NOT EXISTS idx_h_index_citations_d63_runs_ok ON h_index_citations_d63_runs(ok);
SELECT COUNT(*) AS run_count
FROM h_index_citations_d63_runs
WHERE ok = 1;
