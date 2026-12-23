CREATE TABLE d1223_logins (uid INTEGER NOT NULL, day_num INTEGER NOT NULL, PRIMARY KEY(uid, day_num));
CREATE TABLE IF NOT EXISTS streak_islands_d1223_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
