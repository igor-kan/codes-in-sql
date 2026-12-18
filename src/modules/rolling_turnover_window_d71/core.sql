CREATE TABLE rolling_turnover_window_d71_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'rolling_turnover_window_d71'
);
