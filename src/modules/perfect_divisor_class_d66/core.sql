CREATE TABLE perfect_divisor_class_d66_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'perfect_divisor_class_d66'
);
