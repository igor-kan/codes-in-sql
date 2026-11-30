CREATE TABLE spearman_rank_corr_d63_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'spearman_rank_corr_d63'
);
