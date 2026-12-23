INSERT INTO d73_support_tickets VALUES (1, 'billing', 10, 30), (2, 'billing', 20, 30), (3, 'billing', 40, 30), (4, 'tech', 30, 30);
CREATE TEMP TABLE _ticket_first_response_d73_chk(flag INTEGER);
CREATE TEMP TRIGGER _ticket_first_response_d73_chk_trg BEFORE INSERT ON _ticket_first_response_d73_chk
BEGIN SELECT CASE WHEN NOT ((SELECT tickets FROM v_d73_first_response WHERE queue = 'billing') = 3 AND (SELECT avg_minutes FROM v_d73_first_response WHERE queue = 'billing') = 23.33 AND (SELECT max_minutes FROM v_d73_first_response WHERE queue = 'billing') = 40 AND (SELECT within_target FROM v_d73_first_response WHERE queue = 'billing') = 2 AND (SELECT target_rate_pct FROM v_d73_first_response WHERE queue = 'tech') = 100.0) THEN RAISE(ABORT, 'unit assertion failed for ticket_first_response_d73') END; END;
INSERT INTO _ticket_first_response_d73_chk VALUES (1);
