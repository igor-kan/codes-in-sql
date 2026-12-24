INSERT INTO d1224_ledger VALUES ('A',1,100),('A',2,-30),('A',3,50),('B',1,200),('B',2,-50);
CREATE TEMP TABLE _running_bal_d1224_chk(flag INTEGER);
CREATE TEMP TRIGGER _running_bal_d1224_chk_trg BEFORE INSERT ON _running_bal_d1224_chk
BEGIN SELECT CASE WHEN NOT ((SELECT running_bal FROM v_d1224_bal WHERE acct='A' AND seq=3) = 120.0 AND (SELECT running_bal FROM v_d1224_bal WHERE acct='B' AND seq=2) = 150.0) THEN RAISE(ABORT, 'unit assertion failed for running_bal_d1224') END; END;
INSERT INTO _running_bal_d1224_chk VALUES (1);
