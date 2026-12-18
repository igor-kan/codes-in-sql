CREATE TABLE inventory_reorder_point_d71_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'inventory_reorder_point_d71'
);
