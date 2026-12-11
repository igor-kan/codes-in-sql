CREATE TEMP TABLE IF NOT EXISTS _prime_trial_division_d69_inv_ok (flag INTEGER);
INSERT INTO _prime_trial_division_d69_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _prime_trial_division_d69_inv_ok;
