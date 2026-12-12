CREATE TABLE d70_monthly (month INTEGER PRIMARY KEY, revenue REAL NOT NULL CHECK(revenue > 0));
CREATE TABLE IF NOT EXISTS month_over_month_growth_d70_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
