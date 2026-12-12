CREATE TABLE month_over_month_growth_d70_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'month_over_month_growth_d70'
);
