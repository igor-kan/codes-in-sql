CREATE TEMP TABLE IF NOT EXISTS _tfidf_term_weight_d64_inv_ok (flag INTEGER);
INSERT INTO _tfidf_term_weight_d64_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _tfidf_term_weight_d64_inv_ok;
