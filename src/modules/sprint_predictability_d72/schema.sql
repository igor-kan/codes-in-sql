CREATE TABLE d72_sprint_results (team TEXT NOT NULL, sprint INTEGER NOT NULL, committed INTEGER NOT NULL CHECK(committed > 0), completed INTEGER NOT NULL CHECK(completed >= 0), PRIMARY KEY(team, sprint));
CREATE TABLE IF NOT EXISTS sprint_predictability_d72_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
