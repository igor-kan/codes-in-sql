CREATE TABLE fibonacci_sequence_d69_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'fibonacci_sequence_d69'
);
