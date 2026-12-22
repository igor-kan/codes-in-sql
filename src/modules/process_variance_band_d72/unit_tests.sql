INSERT INTO d72_line_measurements VALUES (1, 'L1', 10, 10, 2), (2, 'L1', 12, 10, 2), (3, 'L1', 14, 10, 2), (4, 'L2', 20, 20, 1), (5, 'L2', 20, 20, 1);
CREATE TEMP TABLE _process_variance_band_d72_chk(flag INTEGER);
CREATE TEMP TRIGGER _process_variance_band_d72_chk_trg BEFORE INSERT ON _process_variance_band_d72_chk
BEGIN SELECT CASE WHEN NOT ((SELECT mean_value FROM v_d72_process WHERE line_id = 'L1') = 12.0 AND (SELECT pop_variance FROM v_d72_process WHERE line_id = 'L1') = 2.6667 AND (SELECT out_of_tolerance FROM v_d72_process WHERE line_id = 'L1') = 1 AND (SELECT spread FROM v_d72_process WHERE line_id = 'L2') = 0.0 AND (SELECT out_of_tolerance FROM v_d72_process WHERE line_id = 'L2') = 0) THEN RAISE(ABORT, 'unit assertion failed for process_variance_band_d72') END; END;
INSERT INTO _process_variance_band_d72_chk VALUES (1);
