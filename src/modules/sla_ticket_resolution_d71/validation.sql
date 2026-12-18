INSERT INTO sla_ticket_resolution_d71_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM sla_ticket_resolution_d71_runs
WHERE ok = 1;
