CREATE TABLE d69_assets (id INTEGER PRIMARY KEY, cost REAL NOT NULL CHECK(cost > 0), salvage REAL NOT NULL CHECK(salvage >= 0), life INTEGER NOT NULL CHECK(life >= 1), CHECK(salvage <= cost));
CREATE INDEX idx_d69_assets ON d69_assets(id);
CREATE TABLE IF NOT EXISTS straight_line_depreciation_d69_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
