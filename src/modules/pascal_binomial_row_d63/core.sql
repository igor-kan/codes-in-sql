CREATE TABLE pascal_binomial_row_d63_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'pascal_binomial_row_d63'
);
