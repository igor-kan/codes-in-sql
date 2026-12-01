CREATE TABLE d64_queen_board (board_id INTEGER NOT NULL, queen_id INTEGER NOT NULL, row_no INTEGER NOT NULL, col_no INTEGER NOT NULL, PRIMARY KEY(board_id, queen_id));
CREATE INDEX idx_d64_queen_board ON d64_queen_board(board_id, row_no, col_no);
CREATE TABLE IF NOT EXISTS queen_conflict_pairs_d64_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
