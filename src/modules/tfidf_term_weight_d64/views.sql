CREATE VIEW v_d64_tfidf AS WITH totals AS (SELECT doc_id, SUM(freq) AS total
FROM d64_tfidf_terms
GROUP BY doc_id), df AS (SELECT term, COUNT(*) AS doc_freq
FROM d64_tfidf_terms
GROUP BY term), n AS (SELECT COUNT(*) AS n_docs
FROM d64_tfidf_docs) SELECT t.doc_id AS doc_id, t.term AS term, t.freq AS freq, (t.freq * 1000) / tot.total AS tf_scaled, (n.n_docs * 1000) / df.doc_freq AS idf_scaled, ((t.freq * 1000) / tot.total) * ((n.n_docs * 1000) / df.doc_freq) AS weight
FROM d64_tfidf_terms t JOIN totals tot ON tot.doc_id = t.doc_id JOIN df ON df.term = t.term CROSS JOIN n;
INSERT OR IGNORE INTO tfidf_term_weight_d64_meta VALUES ('module', 'tfidf_term_weight_d64');
