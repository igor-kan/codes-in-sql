CREATE TABLE armstrong_cube_digits_d65_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'armstrong_cube_digits_d65'
);
