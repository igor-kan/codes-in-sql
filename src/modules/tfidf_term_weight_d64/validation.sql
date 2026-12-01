INSERT INTO tfidf_term_weight_d64_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM tfidf_term_weight_d64_runs
WHERE ok = 1;
