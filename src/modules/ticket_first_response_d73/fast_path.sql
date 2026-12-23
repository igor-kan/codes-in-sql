CREATE INDEX IF NOT EXISTS idx_ticket_first_response_d73_runs_ok ON ticket_first_response_d73_runs(ok);
SELECT COUNT(*) AS run_count
FROM ticket_first_response_d73_runs
WHERE ok = 1;
