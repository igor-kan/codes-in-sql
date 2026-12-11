CREATE TEMP TABLE _prime_trial_division_d69_prop(flag INTEGER);
CREATE TEMP TRIGGER _prime_trial_division_d69_prop_trg BEFORE INSERT ON _prime_trial_division_d69_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d69_prime) = 6 AND (SELECT SUM(is_prime) FROM v_d69_prime) = 3 AND (SELECT COUNT(*) FROM v_d69_prime WHERE n < 2) = 0 AND (SELECT MAX(n) FROM v_d69_prime) = 15 AND (SELECT COUNT(*) FROM v_d69_prime WHERE is_prime = 1) = 3) THEN RAISE(ABORT, 'property assertion failed for prime_trial_division_d69') END; END;
INSERT INTO _prime_trial_division_d69_prop VALUES (1);
