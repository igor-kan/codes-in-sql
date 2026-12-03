INSERT INTO d65_sieve_config VALUES (50);
CREATE TEMP TABLE _sieve_primes_upto_d65_chk(flag INTEGER);
CREATE TEMP TRIGGER _sieve_primes_upto_d65_chk_trg BEFORE INSERT ON _sieve_primes_upto_d65_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_primes) = 15 AND (SELECT COUNT(*) FROM v_d65_primes WHERE prime = 2) = 1 AND (SELECT COUNT(*) FROM v_d65_primes WHERE prime = 47) = 1 AND (SELECT COUNT(*) FROM v_d65_primes WHERE prime = 49) = 0 AND (SELECT MIN(prime) FROM v_d65_primes) = 2 AND (SELECT MAX(prime) FROM v_d65_primes) = 47) THEN RAISE(ABORT, 'unit assertion failed for sieve_primes_upto_d65') END; END;
INSERT INTO _sieve_primes_upto_d65_chk VALUES (1);
