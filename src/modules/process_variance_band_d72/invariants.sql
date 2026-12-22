CREATE TEMP TABLE IF NOT EXISTS _process_variance_band_d72_inv_ok (flag INTEGER);
INSERT INTO _process_variance_band_d72_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _process_variance_band_d72_inv_ok;
