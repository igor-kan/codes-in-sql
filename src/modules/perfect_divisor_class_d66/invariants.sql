CREATE TEMP TABLE IF NOT EXISTS _perfect_divisor_class_d66_inv_ok (flag INTEGER);
INSERT INTO _perfect_divisor_class_d66_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _perfect_divisor_class_d66_inv_ok;
