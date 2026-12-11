INSERT INTO d69_vwap_trades VALUES (1, 'AAPL', 10.0, 100), (2, 'AAPL', 11.0, 200), (3, 'MSFT', 20.0, 50), (4, 'MSFT', 30.0, 50);
CREATE TEMP TABLE _vwap_group_d69_chk(flag INTEGER);
CREATE TEMP TRIGGER _vwap_group_d69_chk_trg BEFORE INSERT ON _vwap_group_d69_chk
BEGIN SELECT CASE WHEN NOT ((SELECT ROUND(vwap, 4) FROM v_d69_vwap WHERE sym = 'AAPL') = 10.6667 AND (SELECT ROUND(vwap, 4) FROM v_d69_vwap WHERE sym = 'MSFT') = 25.0 AND (SELECT total_qty FROM v_d69_vwap WHERE sym = 'AAPL') = 300 AND (SELECT trades FROM v_d69_vwap WHERE sym = 'MSFT') = 2) THEN RAISE(ABORT, 'unit assertion failed for vwap_group_d69') END; END;
INSERT INTO _vwap_group_d69_chk VALUES (1);
