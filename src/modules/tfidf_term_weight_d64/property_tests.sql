CREATE TEMP TABLE _tfidf_term_weight_d64_prop(flag INTEGER);
CREATE TEMP TRIGGER _tfidf_term_weight_d64_prop_trg BEFORE INSERT ON _tfidf_term_weight_d64_prop
BEGIN SELECT CASE WHEN NOT ((SELECT idf_scaled FROM v_d64_tfidf WHERE term = 'date' LIMIT 1) < (SELECT idf_scaled FROM v_d64_tfidf WHERE term = 'apple' LIMIT 1) AND (SELECT COUNT(*) FROM v_d64_tfidf WHERE weight <= 0) = 0 AND (SELECT COUNT(*) FROM v_d64_tfidf) = 9) THEN RAISE(ABORT, 'property assertion failed for tfidf_term_weight_d64') END; END;
INSERT INTO _tfidf_term_weight_d64_prop VALUES (1);
