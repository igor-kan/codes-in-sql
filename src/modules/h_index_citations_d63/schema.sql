CREATE TABLE d63_hindex_researchers (researcher_id INTEGER PRIMARY KEY, name TEXT NOT NULL);
CREATE TABLE d63_hindex_papers (researcher_id INTEGER NOT NULL, paper_id INTEGER NOT NULL, citations INTEGER NOT NULL CHECK(citations >= 0), PRIMARY KEY(researcher_id, paper_id));
CREATE INDEX idx_d63_hindex_papers ON d63_hindex_papers(researcher_id, citations DESC);
CREATE TABLE IF NOT EXISTS h_index_citations_d63_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
