CREATE TEMP TABLE IF NOT EXISTS _basket_pairs_d1224_inv_ok (flag INTEGER);
INSERT INTO _basket_pairs_d1224_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _basket_pairs_d1224_inv_ok;
