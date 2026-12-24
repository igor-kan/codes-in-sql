CREATE TABLE overlap_pairs_d1224_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'overlap_pairs_d1224'
);
