CREATE TEMP TABLE _ticket_first_response_d73_prop(flag INTEGER);
CREATE TEMP TRIGGER _ticket_first_response_d73_prop_trg BEFORE INSERT ON _ticket_first_response_d73_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d73_first_response) = 2 AND (SELECT SUM(tickets) FROM v_d73_first_response) = 4 AND (SELECT COUNT(*) FROM v_d73_first_response WHERE within_target > tickets) = 0 AND (SELECT COUNT(*) FROM v_d73_first_response WHERE target_rate_pct < 0 OR target_rate_pct > 100) = 0) THEN RAISE(ABORT, 'property assertion failed for ticket_first_response_d73') END; END;
INSERT INTO _ticket_first_response_d73_prop VALUES (1);
