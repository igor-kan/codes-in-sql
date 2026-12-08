BEGIN IMMEDIATE;
INSERT INTO palindrome_reverse_d67_runs (ok, note) VALUES (1, 'tx_update');
UPDATE palindrome_reverse_d67_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
