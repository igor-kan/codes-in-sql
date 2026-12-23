CREATE TABLE d73_solar_hourly (reading_id INTEGER PRIMARY KEY, plant_id TEXT NOT NULL, generated_mwh REAL NOT NULL CHECK(generated_mwh >= 0), capacity_mw REAL NOT NULL CHECK(capacity_mw > 0));
CREATE TABLE IF NOT EXISTS solar_capacity_factor_d73_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
