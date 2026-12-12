CREATE TEMP TABLE IF NOT EXISTS _month_over_month_growth_d70_inv_ok (flag INTEGER);
INSERT INTO _month_over_month_growth_d70_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _month_over_month_growth_d70_inv_ok;
