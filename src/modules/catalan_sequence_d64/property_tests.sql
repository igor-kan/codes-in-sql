CREATE TEMP TABLE _catalan_sequence_d64_prop(flag INTEGER);
CREATE TEMP TRIGGER _catalan_sequence_d64_prop_trg BEFORE INSERT ON _catalan_sequence_d64_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d64_catalan a JOIN v_d64_catalan b ON b.n = a.n + 1 WHERE a.n >= 1 AND b.catalan <= a.catalan) = 0 AND (SELECT COUNT(*) FROM v_d64_catalan) = (SELECT MAX(n) + 1 FROM d64_catalan_config) AND (SELECT COUNT(*) FROM v_d64_catalan WHERE catalan <= 0) = 0) THEN RAISE(ABORT, 'property assertion failed for catalan_sequence_d64') END; END;
INSERT INTO _catalan_sequence_d64_prop VALUES (1);
