CREATE TABLE d62_apportion_parties (party_id INTEGER PRIMARY KEY, votes INTEGER NOT NULL CHECK(votes > 0));
CREATE INDEX idx_d62_apportion_votes ON d62_apportion_parties(votes DESC);
CREATE TABLE IF NOT EXISTS hamilton_apportionment_d62_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
