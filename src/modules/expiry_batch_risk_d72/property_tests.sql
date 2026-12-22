CREATE TEMP TABLE _expiry_batch_risk_d72_prop(flag INTEGER);
CREATE TEMP TRIGGER _expiry_batch_risk_d72_prop_trg BEFORE INSERT ON _expiry_batch_risk_d72_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d72_expiry_risk) = 2 AND (SELECT SUM(total_qty) FROM v_d72_expiry_risk) = 280 AND (SELECT COUNT(*) FROM v_d72_expiry_risk WHERE expired_qty + near_expiry_qty + fresh_qty <> total_qty) = 0 AND (SELECT COUNT(*) FROM v_d72_expiry_risk WHERE risk_rate < 0 OR risk_rate > 1) = 0) THEN RAISE(ABORT, 'property assertion failed for expiry_batch_risk_d72') END; END;
INSERT INTO _expiry_batch_risk_d72_prop VALUES (1);
