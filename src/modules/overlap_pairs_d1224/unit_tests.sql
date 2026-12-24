INSERT INTO d1224_bookings VALUES ('R1',1,10,20),('R1',2,15,25),('R1',3,20,30),('R2',4,10,30);
CREATE TEMP TABLE _overlap_pairs_d1224_chk(flag INTEGER);
CREATE TEMP TRIGGER _overlap_pairs_d1224_chk_trg BEFORE INSERT ON _overlap_pairs_d1224_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d1224_conflicts) = 2 AND (SELECT COUNT(*) FROM v_d1224_conflicts WHERE a_id=1 AND b_id=2) = 1) THEN RAISE(ABORT, 'unit assertion failed for overlap_pairs_d1224') END; END;
INSERT INTO _overlap_pairs_d1224_chk VALUES (1);
