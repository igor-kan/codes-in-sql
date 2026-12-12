INSERT INTO d70_ledger VALUES (1, 'A', 100), (2, 'A', -30), (3, 'A', 50), (4, 'B', 10);
CREATE TEMP TABLE _running_balance_ledger_d70_chk(flag INTEGER);
CREATE TEMP TRIGGER _running_balance_ledger_d70_chk_trg BEFORE INSERT ON _running_balance_ledger_d70_chk
BEGIN SELECT CASE WHEN NOT ((SELECT running FROM v_d70_running WHERE id = 1) = 100 AND (SELECT running FROM v_d70_running WHERE id = 2) = 70 AND (SELECT running FROM v_d70_running WHERE id = 3) = 120 AND (SELECT running FROM v_d70_running WHERE id = 4) = 10) THEN RAISE(ABORT, 'unit assertion failed for running_balance_ledger_d70') END; END;
INSERT INTO _running_balance_ledger_d70_chk VALUES (1);
