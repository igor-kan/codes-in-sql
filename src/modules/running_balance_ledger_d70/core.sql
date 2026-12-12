CREATE TABLE running_balance_ledger_d70_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'running_balance_ledger_d70'
);
