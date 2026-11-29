CREATE TABLE d62_reg_points (series_id INTEGER NOT NULL, x INTEGER NOT NULL, y INTEGER NOT NULL, PRIMARY KEY(series_id, x));
CREATE INDEX idx_d62_reg_points_series ON d62_reg_points(series_id);
CREATE TABLE IF NOT EXISTS ols_slope_normal_d62_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
