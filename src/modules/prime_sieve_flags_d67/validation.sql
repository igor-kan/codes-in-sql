INSERT INTO prime_sieve_flags_d67_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM prime_sieve_flags_d67_runs
WHERE ok = 1;
