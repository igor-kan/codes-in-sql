BEGIN IMMEDIATE;
INSERT INTO ticket_first_response_d73_runs (ok, note) VALUES (1, 'tx_update');
UPDATE ticket_first_response_d73_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
