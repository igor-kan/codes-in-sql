INSERT INTO d66_intervals VALUES (1, 1, 5), (2, 4, 8), (3, 10, 12), (4, 11, 15), (5, 20, 21);
CREATE TEMP TABLE _interval_merge_overlap_d66_chk(flag INTEGER);
CREATE TEMP TRIGGER _interval_merge_overlap_d66_chk_trg BEFORE INSERT ON _interval_merge_overlap_d66_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_merged) = 3 AND (SELECT merged_start FROM v_d66_merged WHERE grp = 1) = 1 AND (SELECT merged_end FROM v_d66_merged WHERE grp = 1) = 8 AND (SELECT merged_count FROM v_d66_merged WHERE grp = 2) = 2) THEN RAISE(ABORT, 'unit assertion failed for interval_merge_overlap_d66') END; END;
INSERT INTO _interval_merge_overlap_d66_chk VALUES (1);
