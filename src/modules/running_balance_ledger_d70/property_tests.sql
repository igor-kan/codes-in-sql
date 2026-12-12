CREATE TEMP TABLE _running_balance_ledger_d70_prop(flag INTEGER);
CREATE TEMP TRIGGER _running_balance_ledger_d70_prop_trg BEFORE INSERT ON _running_balance_ledger_d70_prop
BEGIN SELECT CASE WHEN NOT ((SELECT running FROM v_d70_running WHERE id = 3) = (SELECT SUM(amt) FROM d70_ledger WHERE acct = 'A') AND (SELECT COUNT(*) FROM v_d70_running) = 4 AND (SELECT COUNT(*) FROM v_d70_running WHERE running IS NULL) = 0) THEN RAISE(ABORT, 'property assertion failed for running_balance_ledger_d70') END; END;
INSERT INTO _running_balance_ledger_d70_prop VALUES (1);
