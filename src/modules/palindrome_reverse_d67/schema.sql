CREATE TABLE d67_words (id INTEGER PRIMARY KEY, word TEXT NOT NULL CHECK(length(word) > 0));
CREATE INDEX idx_d67_words ON d67_words(id);
CREATE TABLE IF NOT EXISTS palindrome_reverse_d67_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
