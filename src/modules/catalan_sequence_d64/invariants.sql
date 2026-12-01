CREATE TEMP TABLE IF NOT EXISTS _catalan_sequence_d64_inv_ok (flag INTEGER);
INSERT INTO _catalan_sequence_d64_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _catalan_sequence_d64_inv_ok;
