CREATE TABLE paren_nesting_depth_d62_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'paren_nesting_depth_d62'
);
