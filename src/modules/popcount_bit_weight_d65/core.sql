CREATE TABLE popcount_bit_weight_d65_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'popcount_bit_weight_d65'
);
