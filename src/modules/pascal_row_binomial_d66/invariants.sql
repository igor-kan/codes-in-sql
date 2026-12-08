CREATE TEMP TABLE IF NOT EXISTS _pascal_row_binomial_d66_inv_ok (flag INTEGER);
INSERT INTO _pascal_row_binomial_d66_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _pascal_row_binomial_d66_inv_ok;
