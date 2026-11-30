INSERT INTO d63_control_points VALUES (1,1,10),(1,2,12),(1,3,11),(1,4,13),(2,1,5),(2,2,5),(2,3,5),(2,4,5);
CREATE TEMP TABLE _control_chart_moving_range_d63_chk(flag INTEGER);
CREATE TEMP TRIGGER _control_chart_moving_range_d63_chk_trg BEFORE INSERT ON _control_chart_moving_range_d63_chk
BEGIN SELECT CASE WHEN NOT ((SELECT n FROM v_d63_control WHERE series_id=1) = 4 AND (SELECT mr_total FROM v_d63_control WHERE series_id=1) = 5 AND (SELECT ucl_x100_num FROM v_d63_control WHERE series_id=1) = 19120 AND (SELECT lcl_x100_num FROM v_d63_control WHERE series_id=1) = 8480 AND (SELECT ucl_x100_num FROM v_d63_control WHERE series_id=2) = (SELECT lcl_x100_num FROM v_d63_control WHERE series_id=2)) THEN RAISE(ABORT, 'unit assertion failed for control_chart_moving_range_d63') END; END;
INSERT INTO _control_chart_moving_range_d63_chk VALUES (1);
