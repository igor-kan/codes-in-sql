CREATE VIEW v_d1224_conflicts AS SELECT a.res, a.id AS a_id, b.id AS b_id
FROM d1224_bookings a JOIN d1224_bookings b ON a.res = b.res AND a.id < b.id AND a.s_ts < b.e_ts AND b.s_ts < a.e_ts;
INSERT OR IGNORE INTO overlap_pairs_d1224_meta VALUES ('module', 'overlap_pairs_d1224');
