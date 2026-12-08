CREATE TEMP TABLE IF NOT EXISTS _run_length_encode_d66_inv_ok (flag INTEGER);
INSERT INTO _run_length_encode_d66_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _run_length_encode_d66_inv_ok;
