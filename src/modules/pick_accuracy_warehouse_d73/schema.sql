CREATE TABLE d73_pick_lines (line_id INTEGER PRIMARY KEY, picker TEXT NOT NULL, picked_units INTEGER NOT NULL CHECK(picked_units > 0), error_units INTEGER NOT NULL CHECK(error_units >= 0));
CREATE TABLE IF NOT EXISTS pick_accuracy_warehouse_d73_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
