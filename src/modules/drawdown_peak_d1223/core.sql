CREATE TABLE drawdown_peak_d1223_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'drawdown_peak_d1223'
);
