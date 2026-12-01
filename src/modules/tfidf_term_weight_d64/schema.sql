CREATE TABLE d64_tfidf_docs (doc_id INTEGER PRIMARY KEY, doc_name TEXT NOT NULL);
CREATE TABLE d64_tfidf_terms (doc_id INTEGER NOT NULL, term TEXT NOT NULL, freq INTEGER NOT NULL CHECK(freq > 0), PRIMARY KEY(doc_id, term));
CREATE INDEX idx_d64_tfidf_terms ON d64_tfidf_terms(term, doc_id);
CREATE TABLE IF NOT EXISTS tfidf_term_weight_d64_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
