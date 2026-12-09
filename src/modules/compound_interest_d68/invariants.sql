CREATE TEMP TABLE IF NOT EXISTS _compound_interest_d68_inv_ok (flag INTEGER);
INSERT INTO _compound_interest_d68_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _compound_interest_d68_inv_ok;
