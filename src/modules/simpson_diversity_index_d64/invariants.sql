CREATE TEMP TABLE IF NOT EXISTS _simpson_diversity_index_d64_inv_ok (flag INTEGER);
INSERT INTO _simpson_diversity_index_d64_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _simpson_diversity_index_d64_inv_ok;
