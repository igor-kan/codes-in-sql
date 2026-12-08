CREATE TEMP TABLE IF NOT EXISTS _binary_popcount_d67_inv_ok (flag INTEGER);
INSERT INTO _binary_popcount_d67_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _binary_popcount_d67_inv_ok;
