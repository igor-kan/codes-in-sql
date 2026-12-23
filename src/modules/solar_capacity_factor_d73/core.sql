CREATE TABLE solar_capacity_factor_d73_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'solar_capacity_factor_d73'
);
