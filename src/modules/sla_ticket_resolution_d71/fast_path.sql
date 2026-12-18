CREATE INDEX IF NOT EXISTS idx_sla_ticket_resolution_d71_runs_ok ON sla_ticket_resolution_d71_runs(ok);
SELECT COUNT(*) AS run_count
FROM sla_ticket_resolution_d71_runs
WHERE ok = 1;
