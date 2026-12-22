CREATE TABLE d72_meter_daily (meter_id TEXT NOT NULL, day INTEGER NOT NULL, kwh REAL NOT NULL CHECK(kwh >= 0), peak_kw REAL NOT NULL CHECK(peak_kw > 0), PRIMARY KEY(meter_id, day));
CREATE TABLE IF NOT EXISTS meter_load_factor_d72_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
