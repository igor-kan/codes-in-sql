INSERT INTO d69_assets VALUES (1, 1000.0, 100.0, 3), (2, 500.0, 0.0, 2);
CREATE TEMP TABLE _straight_line_depreciation_d69_chk(flag INTEGER);
CREATE TEMP TRIGGER _straight_line_depreciation_d69_chk_trg BEFORE INSERT ON _straight_line_depreciation_d69_chk
BEGIN SELECT CASE WHEN NOT ((SELECT ROUND(book, 4) FROM v_d69_depr WHERE id = 1 AND yr = 3) = 100.0 AND (SELECT ROUND(book, 4) FROM v_d69_depr WHERE id = 1 AND yr = 1) = 700.0 AND (SELECT ROUND(book, 4) FROM v_d69_depr WHERE id = 2 AND yr = 2) = 0.0 AND (SELECT COUNT(*) FROM v_d69_depr WHERE id = 1) = 4) THEN RAISE(ABORT, 'unit assertion failed for straight_line_depreciation_d69') END; END;
INSERT INTO _straight_line_depreciation_d69_chk VALUES (1);
