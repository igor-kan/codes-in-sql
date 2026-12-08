INSERT INTO d67_prime_limit VALUES (30);
CREATE TEMP TABLE _prime_sieve_flags_d67_chk(flag INTEGER);
CREATE TEMP TRIGGER _prime_sieve_flags_d67_chk_trg BEFORE INSERT ON _prime_sieve_flags_d67_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_primes) = 10 AND (SELECT MIN(p) FROM v_d67_primes) = 2 AND (SELECT MAX(p) FROM v_d67_primes) = 29 AND (SELECT COUNT(*) FROM v_d67_primes WHERE p = 4) = 0) THEN RAISE(ABORT, 'unit assertion failed for prime_sieve_flags_d67') END; END;
INSERT INTO _prime_sieve_flags_d67_chk VALUES (1);
