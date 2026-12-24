CREATE TEMP TABLE _overlap_pairs_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _overlap_pairs_d1224_prop_trg BEFORE INSERT ON _overlap_pairs_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MIN(a_id < b_id) FROM v_d1224_conflicts) = 1) THEN RAISE(ABORT, 'property assertion failed for overlap_pairs_d1224') END; END;
INSERT INTO _overlap_pairs_d1224_prop VALUES (1);
