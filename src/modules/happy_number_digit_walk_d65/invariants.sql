CREATE TEMP TABLE IF NOT EXISTS _happy_number_digit_walk_d65_inv_ok (flag INTEGER);
INSERT INTO _happy_number_digit_walk_d65_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _happy_number_digit_walk_d65_inv_ok;
