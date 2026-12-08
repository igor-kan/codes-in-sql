CREATE TEMP TABLE _interval_merge_overlap_d66_prop(flag INTEGER);
CREATE TEMP TRIGGER _interval_merge_overlap_d66_prop_trg BEFORE INSERT ON _interval_merge_overlap_d66_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_merged WHERE merged_start > merged_end) = 0 AND (SELECT COUNT(*) FROM v_d66_merged) = 3 AND (SELECT SUM(merged_count) FROM v_d66_merged) = 5) THEN RAISE(ABORT, 'property assertion failed for interval_merge_overlap_d66') END; END;
INSERT INTO _interval_merge_overlap_d66_prop VALUES (1);
