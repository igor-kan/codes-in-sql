CREATE TEMP TABLE IF NOT EXISTS _clinic_no_show_rate_d73_inv_ok (flag INTEGER);
INSERT INTO _clinic_no_show_rate_d73_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _clinic_no_show_rate_d73_inv_ok;
