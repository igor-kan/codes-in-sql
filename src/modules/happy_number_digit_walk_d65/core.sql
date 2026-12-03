CREATE TABLE happy_number_digit_walk_d65_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'happy_number_digit_walk_d65'
);
