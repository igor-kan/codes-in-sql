BEGIN IMMEDIATE;
INSERT INTO sla_ticket_resolution_d71_runs (ok, note) VALUES (1, 'tx_update');
UPDATE sla_ticket_resolution_d71_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
