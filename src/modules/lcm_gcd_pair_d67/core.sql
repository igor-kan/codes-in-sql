CREATE TABLE lcm_gcd_pair_d67_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'lcm_gcd_pair_d67'
);
