CREATE TEMP TABLE _vwap_group_d69_prop(flag INTEGER);
CREATE TEMP TRIGGER _vwap_group_d69_prop_trg BEFORE INSERT ON _vwap_group_d69_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d69_vwap) = 2 AND (SELECT SUM(total_qty) FROM v_d69_vwap) = 400 AND (SELECT COUNT(*) FROM v_d69_vwap WHERE vwap < 0) = 0 AND (SELECT COUNT(*) FROM v_d69_vwap WHERE vwap > 30) = 0 AND (SELECT COUNT(*) FROM v_d69_vwap WHERE trades < 1) = 0) THEN RAISE(ABORT, 'property assertion failed for vwap_group_d69') END; END;
INSERT INTO _vwap_group_d69_prop VALUES (1);
