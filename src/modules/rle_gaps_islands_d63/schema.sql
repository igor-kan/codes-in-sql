CREATE TABLE d63_rle_events (stream_id INTEGER NOT NULL, seq INTEGER NOT NULL, symbol TEXT NOT NULL, PRIMARY KEY(stream_id, seq));
CREATE INDEX idx_d63_rle_events ON d63_rle_events(stream_id, seq);
CREATE TABLE IF NOT EXISTS rle_gaps_islands_d63_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
