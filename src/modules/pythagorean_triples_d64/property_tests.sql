CREATE TEMP TABLE _pythagorean_triples_d64_prop(flag INTEGER);
CREATE TEMP TRIGGER _pythagorean_triples_d64_prop_trg BEFORE INSERT ON _pythagorean_triples_d64_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d64_pythag_triples WHERE NOT (a < b AND b < c) OR a * a + b * b != c * c OR c > (SELECT MAX(limit_n) FROM d64_pythag_config)) = 0 AND (SELECT COUNT(*) FROM v_d64_pythag_triples) = 6) THEN RAISE(ABORT, 'property assertion failed for pythagorean_triples_d64') END; END;
INSERT INTO _pythagorean_triples_d64_prop VALUES (1);
