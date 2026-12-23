INSERT INTO ticket_first_response_d73_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM ticket_first_response_d73_runs
WHERE ok = 1;
