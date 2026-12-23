INSERT INTO d1223_cdc VALUES ('E1',100,1,'a'),('E1',100,2,'b'),('E2',50,1,'x'),('E2',80,1,'y');
CREATE TEMP TABLE _dedup_latest_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _dedup_latest_d1223_chk_trg BEFORE INSERT ON _dedup_latest_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT val FROM v_d1223_latest WHERE entity='E1') = 'b' AND (SELECT val FROM v_d1223_latest WHERE entity='E2') = 'y') THEN RAISE(ABORT, 'unit assertion failed for dedup_latest_d1223') END; END;
INSERT INTO _dedup_latest_d1223_chk VALUES (1);
