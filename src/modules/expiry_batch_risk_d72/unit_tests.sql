INSERT INTO d72_stock_batches VALUES (1, 'W1', 'milk', 100, 5, 10), (2, 'W1', 'milk', 50, 12, 10), (3, 'W1', 'butter', 50, 30, 10), (4, 'W2', 'juice', 80, 25, 10);
CREATE TEMP TABLE _expiry_batch_risk_d72_chk(flag INTEGER);
CREATE TEMP TRIGGER _expiry_batch_risk_d72_chk_trg BEFORE INSERT ON _expiry_batch_risk_d72_chk
BEGIN SELECT CASE WHEN NOT ((SELECT expired_qty FROM v_d72_expiry_risk WHERE warehouse = 'W1') = 100 AND (SELECT near_expiry_qty FROM v_d72_expiry_risk WHERE warehouse = 'W1') = 50 AND (SELECT fresh_qty FROM v_d72_expiry_risk WHERE warehouse = 'W1') = 50 AND (SELECT risk_rate FROM v_d72_expiry_risk WHERE warehouse = 'W1') = 0.75 AND (SELECT risk_rate FROM v_d72_expiry_risk WHERE warehouse = 'W2') = 0.0) THEN RAISE(ABORT, 'unit assertion failed for expiry_batch_risk_d72') END; END;
INSERT INTO _expiry_batch_risk_d72_chk VALUES (1);
