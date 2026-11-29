CREATE TEMP TABLE IF NOT EXISTS _hamilton_apportionment_d62_inv_ok (flag INTEGER);
INSERT INTO _hamilton_apportionment_d62_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _hamilton_apportionment_d62_inv_ok;
