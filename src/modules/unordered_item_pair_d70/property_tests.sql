CREATE TEMP TABLE _unordered_item_pair_d70_prop(flag INTEGER);
CREATE TEMP TRIGGER _unordered_item_pair_d70_prop_trg BEFORE INSERT ON _unordered_item_pair_d70_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d70_pairs) = (SELECT COUNT(*) * (COUNT(*) - 1) / 2 FROM d70_pair_items) AND (SELECT COUNT(DISTINCT pair) FROM v_d70_pairs) = 6 AND (SELECT COUNT(*) FROM v_d70_pairs WHERE id_a >= id_b) = 0) THEN RAISE(ABORT, 'property assertion failed for unordered_item_pair_d70') END; END;
INSERT INTO _unordered_item_pair_d70_prop VALUES (1);
