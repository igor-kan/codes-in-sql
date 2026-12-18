CREATE TABLE d71_tickets (ticket_id INTEGER PRIMARY KEY, priority TEXT NOT NULL, opened_hr INTEGER NOT NULL, closed_hr INTEGER NOT NULL CHECK(closed_hr >= opened_hr), sla_hr INTEGER NOT NULL CHECK(sla_hr > 0));
CREATE TABLE IF NOT EXISTS sla_ticket_resolution_d71_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
