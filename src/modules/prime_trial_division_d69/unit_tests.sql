INSERT INTO d69_prime_inputs VALUES (1, 2), (2, 3), (3, 4), (4, 9), (5, 13), (6, 15);
CREATE TEMP TABLE _prime_trial_division_d69_chk(flag INTEGER);
CREATE TEMP TRIGGER _prime_trial_division_d69_chk_trg BEFORE INSERT ON _prime_trial_division_d69_chk
BEGIN SELECT CASE WHEN NOT ((SELECT is_prime FROM v_d69_prime WHERE id = 1) = 1 AND (SELECT is_prime FROM v_d69_prime WHERE id = 2) = 1 AND (SELECT is_prime FROM v_d69_prime WHERE id = 3) = 0 AND (SELECT is_prime FROM v_d69_prime WHERE id = 4) = 0 AND (SELECT is_prime FROM v_d69_prime WHERE id = 5) = 1 AND (SELECT is_prime FROM v_d69_prime WHERE id = 6) = 0) THEN RAISE(ABORT, 'unit assertion failed for prime_trial_division_d69') END; END;
INSERT INTO _prime_trial_division_d69_chk VALUES (1);
