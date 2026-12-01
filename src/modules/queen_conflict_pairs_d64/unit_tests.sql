INSERT INTO d64_queen_board VALUES (1, 1, 0, 0), (1, 2, 1, 1), (1, 3, 2, 2), (1, 4, 3, 3), (2, 1, 0, 1), (2, 2, 1, 3), (2, 3, 2, 0), (2, 4, 3, 2), (3, 1, 0, 0), (3, 2, 0, 2);
CREATE TEMP TABLE _queen_conflict_pairs_d64_chk(flag INTEGER);
CREATE TEMP TRIGGER _queen_conflict_pairs_d64_chk_trg BEFORE INSERT ON _queen_conflict_pairs_d64_chk
BEGIN SELECT CASE WHEN NOT ((SELECT conflict_pairs FROM v_d64_queen_conflicts WHERE board_id = 1) = 6 AND (SELECT conflict_pairs FROM v_d64_queen_conflicts WHERE board_id = 2) = 0 AND (SELECT conflict_pairs FROM v_d64_queen_conflicts WHERE board_id = 3) = 1) THEN RAISE(ABORT, 'unit assertion failed for queen_conflict_pairs_d64') END; END;
INSERT INTO _queen_conflict_pairs_d64_chk VALUES (1);
