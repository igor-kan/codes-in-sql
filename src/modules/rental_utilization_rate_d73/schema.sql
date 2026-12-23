CREATE TABLE d73_rentals (rental_id INTEGER PRIMARY KEY, asset_id TEXT NOT NULL, rented_hours INTEGER NOT NULL CHECK(rented_hours >= 0), idle_hours INTEGER NOT NULL CHECK(idle_hours >= 0));
CREATE TABLE IF NOT EXISTS rental_utilization_rate_d73_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
