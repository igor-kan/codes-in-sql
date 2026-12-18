CREATE TABLE d71_exp_users (variant TEXT NOT NULL, uid INTEGER NOT NULL, converted INTEGER NOT NULL CHECK(converted IN (0, 1)), PRIMARY KEY(variant, uid));
CREATE TABLE IF NOT EXISTS ab_conversion_uplift_d71_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
