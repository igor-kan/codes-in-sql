CREATE TABLE temperature_bucket_hist_d67_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'temperature_bucket_hist_d67'
);
