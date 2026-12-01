CREATE INDEX IF NOT EXISTS idx_pythagorean_triples_d64_runs_ok ON pythagorean_triples_d64_runs(ok);
SELECT COUNT(*) AS run_count
FROM pythagorean_triples_d64_runs
WHERE ok = 1;
