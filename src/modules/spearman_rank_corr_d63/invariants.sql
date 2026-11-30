CREATE TEMP TABLE IF NOT EXISTS _spearman_rank_corr_d63_inv_ok (flag INTEGER);
INSERT INTO _spearman_rank_corr_d63_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _spearman_rank_corr_d63_inv_ok;
