CREATE TABLE pythagorean_triples_d64_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'pythagorean_triples_d64'
);
