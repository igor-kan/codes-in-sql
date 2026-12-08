CREATE TABLE d66_rle_inputs (pos INTEGER PRIMARY KEY, val INTEGER NOT NULL);
CREATE INDEX idx_d66_rle_inputs ON d66_rle_inputs(pos);
CREATE TABLE IF NOT EXISTS run_length_encode_d66_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
