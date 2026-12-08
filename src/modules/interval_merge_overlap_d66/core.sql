CREATE TABLE interval_merge_overlap_d66_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'interval_merge_overlap_d66'
);
