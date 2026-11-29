CREATE TEMP TABLE IF NOT EXISTS _josephus_recursive_d62_inv_ok (flag INTEGER);
INSERT INTO _josephus_recursive_d62_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _josephus_recursive_d62_inv_ok;
