CREATE TABLE taxicab_cube_pair_sums_d65_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'taxicab_cube_pair_sums_d65'
);
