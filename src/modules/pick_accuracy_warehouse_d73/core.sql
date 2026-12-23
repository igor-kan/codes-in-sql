CREATE TABLE pick_accuracy_warehouse_d73_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'pick_accuracy_warehouse_d73'
);
