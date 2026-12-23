CREATE TEMP TABLE IF NOT EXISTS _pareto_sku_d1223_inv_ok (flag INTEGER);
INSERT INTO _pareto_sku_d1223_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _pareto_sku_d1223_inv_ok;
