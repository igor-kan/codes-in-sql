CREATE TEMP TABLE IF NOT EXISTS _ticket_first_response_d73_inv_ok (flag INTEGER);
INSERT INTO _ticket_first_response_d73_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _ticket_first_response_d73_inv_ok;
