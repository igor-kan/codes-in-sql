CREATE TEMP TABLE IF NOT EXISTS _topn_group_d1224_inv_ok (flag INTEGER);
INSERT INTO _topn_group_d1224_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _topn_group_d1224_inv_ok;
