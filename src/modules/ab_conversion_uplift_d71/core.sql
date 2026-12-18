CREATE TABLE ab_conversion_uplift_d71_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'ab_conversion_uplift_d71'
);
