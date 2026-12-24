INSERT INTO d1224_basket VALUES (1,'BREAD'),(1,'MILK'),(1,'EGGS'),(2,'BREAD'),(2,'MILK'),(3,'MILK'),(3,'EGGS');
CREATE TEMP TABLE _basket_pairs_d1224_chk(flag INTEGER);
CREATE TEMP TRIGGER _basket_pairs_d1224_chk_trg BEFORE INSERT ON _basket_pairs_d1224_chk
BEGIN SELECT CASE WHEN NOT ((SELECT co_cnt FROM v_d1224_pairs WHERE item_a='BREAD' AND item_b='MILK') = 2) THEN RAISE(ABORT, 'unit assertion failed for basket_pairs_d1224') END; END;
INSERT INTO _basket_pairs_d1224_chk VALUES (1);
