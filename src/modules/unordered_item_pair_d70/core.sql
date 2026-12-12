CREATE TABLE unordered_item_pair_d70_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'unordered_item_pair_d70'
);
