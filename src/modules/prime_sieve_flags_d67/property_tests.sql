CREATE TEMP TABLE _prime_sieve_flags_d67_prop(flag INTEGER);
CREATE TEMP TRIGGER _prime_sieve_flags_d67_prop_trg BEFORE INSERT ON _prime_sieve_flags_d67_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_primes WHERE p < 2) = 0 AND (SELECT COUNT(*) FROM v_d67_primes) = 10 AND (SELECT SUM(p) FROM v_d67_primes) = 129) THEN RAISE(ABORT, 'property assertion failed for prime_sieve_flags_d67') END; END;
INSERT INTO _prime_sieve_flags_d67_prop VALUES (1);
