CREATE TABLE weighted_median_cumulative_d65_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'weighted_median_cumulative_d65'
);
