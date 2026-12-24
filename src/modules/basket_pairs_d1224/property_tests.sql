CREATE TEMP TABLE _basket_pairs_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _basket_pairs_d1224_prop_trg BEFORE INSERT ON _basket_pairs_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MIN(item_a < item_b) FROM v_d1224_pairs) = 1) THEN RAISE(ABORT, 'property assertion failed for basket_pairs_d1224') END; END;
INSERT INTO _basket_pairs_d1224_prop VALUES (1);
