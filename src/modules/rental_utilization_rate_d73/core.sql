CREATE TABLE rental_utilization_rate_d73_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'rental_utilization_rate_d73'
);
