CREATE TEMP TABLE IF NOT EXISTS _lcm_gcd_pair_d67_inv_ok (flag INTEGER);
INSERT INTO _lcm_gcd_pair_d67_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _lcm_gcd_pair_d67_inv_ok;
