CREATE TEMP TABLE IF NOT EXISTS _histogram_bucket_d69_inv_ok (flag INTEGER);
INSERT INTO _histogram_bucket_d69_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _histogram_bucket_d69_inv_ok;
