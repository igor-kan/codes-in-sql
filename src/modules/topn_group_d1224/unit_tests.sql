INSERT INTO d1224_scores VALUES ('A','i1',90),('A','i2',80),('A','i3',70),('B','j1',50),('B','j2',50),('B','j3',40);
CREATE TEMP TABLE _topn_group_d1224_chk(flag INTEGER);
CREATE TEMP TRIGGER _topn_group_d1224_chk_trg BEFORE INSERT ON _topn_group_d1224_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d1224_top2 WHERE cat='A') = 2 AND (SELECT COUNT(*) FROM v_d1224_top2 WHERE cat='B') = 3) THEN RAISE(ABORT, 'unit assertion failed for topn_group_d1224') END; END;
INSERT INTO _topn_group_d1224_chk VALUES (1);
