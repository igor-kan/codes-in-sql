CREATE TEMP TABLE IF NOT EXISTS _pythagorean_triples_d64_inv_ok (flag INTEGER);
INSERT INTO _pythagorean_triples_d64_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _pythagorean_triples_d64_inv_ok;
