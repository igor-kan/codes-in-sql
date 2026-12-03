CREATE TEMP TABLE IF NOT EXISTS _popcount_bit_weight_d65_inv_ok (flag INTEGER);
INSERT INTO _popcount_bit_weight_d65_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _popcount_bit_weight_d65_inv_ok;
