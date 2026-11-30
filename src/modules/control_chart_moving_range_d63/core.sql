CREATE TABLE control_chart_moving_range_d63_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'control_chart_moving_range_d63'
);
