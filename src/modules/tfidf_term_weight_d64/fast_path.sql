CREATE INDEX IF NOT EXISTS idx_tfidf_term_weight_d64_runs_ok ON tfidf_term_weight_d64_runs(ok);
SELECT COUNT(*) AS run_count
FROM tfidf_term_weight_d64_runs
WHERE ok = 1;
