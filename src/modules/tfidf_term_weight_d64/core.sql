CREATE TABLE tfidf_term_weight_d64_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'tfidf_term_weight_d64'
);
