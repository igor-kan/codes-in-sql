CREATE TEMP TABLE _sieve_primes_upto_d65_prop(flag INTEGER);
CREATE TEMP TRIGGER _sieve_primes_upto_d65_prop_trg BEFORE INSERT ON _sieve_primes_upto_d65_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_primes WHERE prime < 2) = 0 AND (SELECT COUNT(*) FROM v_d65_primes p WHERE EXISTS (SELECT 1 FROM v_d65_primes d WHERE d.prime > 1 AND d.prime < p.prime AND p.prime % d.prime = 0)) = 0 AND (SELECT COUNT(*) FROM v_d65_primes) = 15) THEN RAISE(ABORT, 'property assertion failed for sieve_primes_upto_d65') END; END;
INSERT INTO _sieve_primes_upto_d65_prop VALUES (1);
