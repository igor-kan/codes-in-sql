INSERT INTO d62_josephus VALUES (1,7,3),(2,5,2),(3,1,2);
CREATE TEMP TABLE _josephus_recursive_d62_chk(flag INTEGER);
CREATE TEMP TRIGGER _josephus_recursive_d62_chk_trg BEFORE INSERT ON _josephus_recursive_d62_chk
BEGIN SELECT CASE WHEN NOT ((SELECT survivor_position FROM v_d62_josephus WHERE case_id=1) = 4 AND (SELECT survivor_position FROM v_d62_josephus WHERE case_id=3) = 1) THEN RAISE(ABORT, 'unit assertion failed for josephus_recursive_d62') END; END;
INSERT INTO _josephus_recursive_d62_chk VALUES (1);
