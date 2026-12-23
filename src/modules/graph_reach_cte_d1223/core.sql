CREATE TABLE graph_reach_cte_d1223_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'graph_reach_cte_d1223'
);
