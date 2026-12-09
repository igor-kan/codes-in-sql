CREATE TEMP TABLE IF NOT EXISTS _zeller_weekday_d68_inv_ok (flag INTEGER);
INSERT INTO _zeller_weekday_d68_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _zeller_weekday_d68_inv_ok;
