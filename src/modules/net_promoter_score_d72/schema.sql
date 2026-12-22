CREATE TABLE d72_nps_survey (survey_id INTEGER PRIMARY KEY, segment TEXT NOT NULL, score INTEGER NOT NULL CHECK(score BETWEEN 0 AND 10));
CREATE TABLE IF NOT EXISTS net_promoter_score_d72_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
