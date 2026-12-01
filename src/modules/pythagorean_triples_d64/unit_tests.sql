INSERT INTO d64_pythag_config VALUES (20);
CREATE TEMP TABLE _pythagorean_triples_d64_chk(flag INTEGER);
CREATE TEMP TRIGGER _pythagorean_triples_d64_chk_trg BEFORE INSERT ON _pythagorean_triples_d64_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d64_pythag_triples) = 6 AND (SELECT COUNT(*) FROM v_d64_pythag_triples WHERE a = 3 AND b = 4 AND c = 5) = 1 AND (SELECT COUNT(*) FROM v_d64_pythag_triples WHERE a = 5 AND b = 12 AND c = 13) = 1 AND (SELECT COUNT(*) FROM v_d64_pythag_triples WHERE a = 12 AND b = 16 AND c = 20) = 1) THEN RAISE(ABORT, 'unit assertion failed for pythagorean_triples_d64') END; END;
INSERT INTO _pythagorean_triples_d64_chk VALUES (1);
