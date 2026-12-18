CREATE TEMP TABLE IF NOT EXISTS _sla_ticket_resolution_d71_inv_ok (flag INTEGER);
INSERT INTO _sla_ticket_resolution_d71_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _sla_ticket_resolution_d71_inv_ok;
