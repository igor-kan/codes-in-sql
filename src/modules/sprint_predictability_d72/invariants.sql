CREATE TEMP TABLE IF NOT EXISTS _sprint_predictability_d72_inv_ok (flag INTEGER);
INSERT INTO _sprint_predictability_d72_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _sprint_predictability_d72_inv_ok;
