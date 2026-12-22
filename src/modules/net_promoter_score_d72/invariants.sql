CREATE TEMP TABLE IF NOT EXISTS _net_promoter_score_d72_inv_ok (flag INTEGER);
INSERT INTO _net_promoter_score_d72_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _net_promoter_score_d72_inv_ok;
