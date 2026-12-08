CREATE TABLE euclid_gcd_pairs_d66_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'euclid_gcd_pairs_d66'
);
