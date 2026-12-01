INSERT INTO d64_catalan_config VALUES (10);
CREATE TEMP TABLE _catalan_sequence_d64_chk(flag INTEGER);
CREATE TEMP TRIGGER _catalan_sequence_d64_chk_trg BEFORE INSERT ON _catalan_sequence_d64_chk
BEGIN SELECT CASE WHEN NOT ((SELECT catalan FROM v_d64_catalan WHERE n = 4) = 14 AND (SELECT catalan FROM v_d64_catalan WHERE n = 5) = 42 AND (SELECT catalan FROM v_d64_catalan WHERE n = 10) = 16796 AND (SELECT COUNT(*) FROM v_d64_catalan) = 11) THEN RAISE(ABORT, 'unit assertion failed for catalan_sequence_d64') END; END;
INSERT INTO _catalan_sequence_d64_chk VALUES (1);
