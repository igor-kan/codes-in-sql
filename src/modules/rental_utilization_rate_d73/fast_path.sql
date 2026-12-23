CREATE INDEX IF NOT EXISTS idx_rental_utilization_rate_d73_runs_ok ON rental_utilization_rate_d73_runs(ok);
SELECT COUNT(*) AS run_count
FROM rental_utilization_rate_d73_runs
WHERE ok = 1;
