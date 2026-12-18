INSERT INTO d71_tickets VALUES (1, 'high', 0, 5, 4), (2, 'high', 0, 3, 4), (3, 'high', 2, 2, 4), (4, 'low', 0, 10, 20), (5, 'low', 0, 25, 20);
CREATE TEMP TABLE _sla_ticket_resolution_d71_chk(flag INTEGER);
CREATE TEMP TRIGGER _sla_ticket_resolution_d71_chk_trg BEFORE INSERT ON _sla_ticket_resolution_d71_chk
BEGIN SELECT CASE WHEN NOT ((SELECT met FROM v_d71_sla WHERE priority = 'high') = 2 AND (SELECT breached FROM v_d71_sla WHERE priority = 'high') = 1 AND (SELECT met_rate FROM v_d71_sla WHERE priority = 'high') = 0.6667 AND (SELECT met FROM v_d71_sla WHERE priority = 'low') = 1 AND (SELECT met_rate FROM v_d71_sla WHERE priority = 'low') = 0.5) THEN RAISE(ABORT, 'unit assertion failed for sla_ticket_resolution_d71') END; END;
INSERT INTO _sla_ticket_resolution_d71_chk VALUES (1);
