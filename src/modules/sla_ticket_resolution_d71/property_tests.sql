CREATE TEMP TABLE _sla_ticket_resolution_d71_prop(flag INTEGER);
CREATE TEMP TRIGGER _sla_ticket_resolution_d71_prop_trg BEFORE INSERT ON _sla_ticket_resolution_d71_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d71_sla) = 2 AND (SELECT SUM(tickets) FROM v_d71_sla) = 5 AND (SELECT SUM(met) + SUM(breached) FROM v_d71_sla) = (SELECT SUM(tickets) FROM v_d71_sla) AND (SELECT COUNT(*) FROM v_d71_sla WHERE met_rate < 0 OR met_rate > 1) = 0) THEN RAISE(ABORT, 'property assertion failed for sla_ticket_resolution_d71') END; END;
INSERT INTO _sla_ticket_resolution_d71_prop VALUES (1);
