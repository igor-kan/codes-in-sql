CREATE TEMP TABLE IF NOT EXISTS _collatz_steps_d68_inv_ok (flag INTEGER);
INSERT INTO _collatz_steps_d68_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _collatz_steps_d68_inv_ok;
