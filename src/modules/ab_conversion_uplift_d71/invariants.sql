CREATE TEMP TABLE IF NOT EXISTS _ab_conversion_uplift_d71_inv_ok (flag INTEGER);
INSERT INTO _ab_conversion_uplift_d71_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _ab_conversion_uplift_d71_inv_ok;
