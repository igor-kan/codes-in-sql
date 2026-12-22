CREATE TABLE d72_stock_batches (batch_id INTEGER PRIMARY KEY, warehouse TEXT NOT NULL, sku TEXT NOT NULL, qty INTEGER NOT NULL CHECK(qty > 0), expiry_day INTEGER NOT NULL, today INTEGER NOT NULL CHECK(today >= 0));
CREATE TABLE IF NOT EXISTS expiry_batch_risk_d72_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
