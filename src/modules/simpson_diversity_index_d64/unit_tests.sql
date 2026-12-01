INSERT INTO d64_simpson_sites VALUES (1, 's1'), (2, 's2'), (3, 's3');
INSERT INTO d64_simpson_counts VALUES (1, 'A', 3), (1, 'B', 1), (2, 'A', 2), (2, 'B', 2), (3, 'A', 4);
CREATE TEMP TABLE _simpson_diversity_index_d64_chk(flag INTEGER);
CREATE TEMP TRIGGER _simpson_diversity_index_d64_chk_trg BEFORE INSERT ON _simpson_diversity_index_d64_chk
BEGIN SELECT CASE WHEN NOT ((SELECT simpson_x1000 FROM v_d64_simpson WHERE site_id = 1) = 500 AND (SELECT simpson_x1000 FROM v_d64_simpson WHERE site_id = 2) = 333 AND (SELECT simpson_x1000 FROM v_d64_simpson WHERE site_id = 3) = 1000) THEN RAISE(ABORT, 'unit assertion failed for simpson_diversity_index_d64') END; END;
INSERT INTO _simpson_diversity_index_d64_chk VALUES (1);
