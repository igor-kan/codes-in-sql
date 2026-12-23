CREATE TABLE d73_support_tickets (ticket_id INTEGER PRIMARY KEY, queue TEXT NOT NULL, first_response_minutes INTEGER NOT NULL CHECK(first_response_minutes >= 0), target_minutes INTEGER NOT NULL CHECK(target_minutes > 0));
CREATE TABLE IF NOT EXISTS ticket_first_response_d73_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
