CREATE TABLE rle_gaps_islands_d63_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'rle_gaps_islands_d63'
);
