CREATE TABLE device_uptime_availability_d72_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'device_uptime_availability_d72'
);
