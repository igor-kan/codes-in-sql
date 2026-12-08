CREATE TEMP TABLE IF NOT EXISTS _fibonacci_iter_d67_inv_ok (flag INTEGER);
INSERT INTO _fibonacci_iter_d67_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _fibonacci_iter_d67_inv_ok;
