CREATE TABLE d63_control_points (series_id INTEGER NOT NULL, seq INTEGER NOT NULL, x INTEGER NOT NULL, PRIMARY KEY(series_id, seq));
CREATE INDEX idx_d63_control_points ON d63_control_points(series_id, seq);
CREATE TABLE IF NOT EXISTS control_chart_moving_range_d63_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
