CREATE TABLE d73_appointments (appt_id INTEGER PRIMARY KEY, clinic TEXT NOT NULL, status TEXT NOT NULL CHECK(status IN ('attended', 'no_show', 'cancelled')));
CREATE TABLE IF NOT EXISTS clinic_no_show_rate_d73_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
