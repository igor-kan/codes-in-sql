CREATE VIEW v_d64_queen_conflicts AS SELECT a.board_id AS board_id, SUM(CASE WHEN a.row_no = b.row_no OR a.col_no = b.col_no OR ABS(a.row_no - b.row_no) = ABS(a.col_no - b.col_no) THEN 1 ELSE 0 END) AS conflict_pairs, COUNT(*) AS total_pairs
FROM d64_queen_board a JOIN d64_queen_board b ON a.board_id = b.board_id AND a.queen_id < b.queen_id
GROUP BY a.board_id;
INSERT OR IGNORE INTO queen_conflict_pairs_d64_meta VALUES ('module', 'queen_conflict_pairs_d64');
