CREATE TABLE d64_markov_events (stream_id INTEGER NOT NULL, seq INTEGER NOT NULL, symbol TEXT NOT NULL, PRIMARY KEY(stream_id, seq));
CREATE INDEX idx_d64_markov_events ON d64_markov_events(stream_id, seq);
CREATE TABLE IF NOT EXISTS markov_bigram_transition_d64_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
