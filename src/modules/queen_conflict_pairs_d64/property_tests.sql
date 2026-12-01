CREATE TEMP TABLE _queen_conflict_pairs_d64_prop(flag INTEGER);
CREATE TEMP TRIGGER _queen_conflict_pairs_d64_prop_trg BEFORE INSERT ON _queen_conflict_pairs_d64_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d64_queen_conflicts WHERE conflict_pairs > total_pairs OR conflict_pairs < 0) = 0 AND (SELECT conflict_pairs FROM v_d64_queen_conflicts WHERE board_id = 2) = 0 AND (SELECT total_pairs FROM v_d64_queen_conflicts WHERE board_id = 1) = 6) THEN RAISE(ABORT, 'property assertion failed for queen_conflict_pairs_d64') END; END;
INSERT INTO _queen_conflict_pairs_d64_prop VALUES (1);
