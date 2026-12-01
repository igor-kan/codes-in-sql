INSERT INTO d64_tfidf_docs VALUES (1, 'd1'), (2, 'd2'), (3, 'd3');
INSERT INTO d64_tfidf_terms VALUES (1, 'apple', 3), (1, 'banana', 1), (1, 'date', 1), (2, 'apple', 2), (2, 'cherry', 2), (2, 'date', 1), (3, 'banana', 1), (3, 'cherry', 3), (3, 'date', 1);
CREATE TEMP TABLE _tfidf_term_weight_d64_chk(flag INTEGER);
CREATE TEMP TRIGGER _tfidf_term_weight_d64_chk_trg BEFORE INSERT ON _tfidf_term_weight_d64_chk
BEGIN SELECT CASE WHEN NOT ((SELECT weight FROM v_d64_tfidf WHERE doc_id = 1 AND term = 'apple') = 900000 AND (SELECT weight FROM v_d64_tfidf WHERE doc_id = 3 AND term = 'cherry') = 900000 AND (SELECT weight FROM v_d64_tfidf WHERE doc_id = 1 AND term = 'date') = 200000 AND (SELECT COUNT(*) FROM v_d64_tfidf) = 9) THEN RAISE(ABORT, 'unit assertion failed for tfidf_term_weight_d64') END; END;
INSERT INTO _tfidf_term_weight_d64_chk VALUES (1);
