INSERT INTO d70_pair_items VALUES (1, 'x'), (2, 'y'), (3, 'z'), (4, 'w');
CREATE TEMP TABLE _unordered_item_pair_d70_chk(flag INTEGER);
CREATE TEMP TRIGGER _unordered_item_pair_d70_chk_trg BEFORE INSERT ON _unordered_item_pair_d70_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d70_pairs) = 6 AND (SELECT pair FROM v_d70_pairs WHERE id_a = 1 AND id_b = 2) = 'x-y' AND (SELECT pair FROM v_d70_pairs WHERE id_a = 3 AND id_b = 4) = 'z-w' AND (SELECT COUNT(*) FROM v_d70_pairs WHERE id_a >= id_b) = 0) THEN RAISE(ABORT, 'unit assertion failed for unordered_item_pair_d70') END; END;
INSERT INTO _unordered_item_pair_d70_chk VALUES (1);
