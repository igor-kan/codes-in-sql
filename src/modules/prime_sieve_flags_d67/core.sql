CREATE TABLE prime_sieve_flags_d67_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'prime_sieve_flags_d67'
);
