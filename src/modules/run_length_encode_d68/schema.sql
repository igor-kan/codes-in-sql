CREATE TABLE d68_rle_words (id INTEGER PRIMARY KEY, word TEXT NOT NULL CHECK(length(word) > 0));
CREATE INDEX idx_d68_rle_words ON d68_rle_words(id);
CREATE TABLE IF NOT EXISTS run_length_encode_d68_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
