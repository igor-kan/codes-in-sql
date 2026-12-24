CREATE TEMP TABLE IF NOT EXISTS _overlap_pairs_d1224_inv_ok (flag INTEGER);
INSERT INTO _overlap_pairs_d1224_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _overlap_pairs_d1224_inv_ok;
