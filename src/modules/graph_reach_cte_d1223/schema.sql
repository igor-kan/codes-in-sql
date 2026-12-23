CREATE TABLE d1223_edges (src TEXT NOT NULL, dst TEXT NOT NULL, PRIMARY KEY(src, dst));
CREATE TABLE IF NOT EXISTS graph_reach_cte_d1223_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
