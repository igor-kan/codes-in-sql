CREATE TABLE ols_slope_normal_d62_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'ols_slope_normal_d62'
);
