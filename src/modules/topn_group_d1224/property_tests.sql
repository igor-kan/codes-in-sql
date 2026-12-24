CREATE TEMP TABLE _topn_group_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _topn_group_d1224_prop_trg BEFORE INSERT ON _topn_group_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MAX(rk) FROM v_d1224_top2) <= 2) THEN RAISE(ABORT, 'property assertion failed for topn_group_d1224') END; END;
INSERT INTO _topn_group_d1224_prop VALUES (1);
