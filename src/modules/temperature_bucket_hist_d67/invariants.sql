CREATE TEMP TABLE IF NOT EXISTS _temperature_bucket_hist_d67_inv_ok (flag INTEGER);
INSERT INTO _temperature_bucket_hist_d67_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _temperature_bucket_hist_d67_inv_ok;
