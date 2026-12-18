CREATE TABLE d71_sku_demand (sku TEXT NOT NULL, day INTEGER NOT NULL, demand INTEGER NOT NULL CHECK(demand >= 0), lead_days INTEGER NOT NULL CHECK(lead_days > 0), PRIMARY KEY(sku, day));
CREATE TABLE IF NOT EXISTS inventory_reorder_point_d71_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
