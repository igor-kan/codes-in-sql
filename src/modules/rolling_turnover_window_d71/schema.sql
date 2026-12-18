CREATE TABLE d71_daily_stock (day INTEGER PRIMARY KEY, cogs REAL NOT NULL CHECK(cogs >= 0), inventory REAL NOT NULL CHECK(inventory > 0));
CREATE TABLE IF NOT EXISTS rolling_turnover_window_d71_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
