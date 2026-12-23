CREATE TABLE d73_coupons (coupon_id INTEGER PRIMARY KEY, campaign TEXT NOT NULL, redeemed INTEGER NOT NULL CHECK(redeemed IN (0, 1)), discount_cents INTEGER NOT NULL CHECK(discount_cents > 0));
CREATE TABLE IF NOT EXISTS coupon_redemption_rate_d73_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
