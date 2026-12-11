CREATE TEMP TABLE _straight_line_depreciation_d69_prop(flag INTEGER);
CREATE TEMP TRIGGER _straight_line_depreciation_d69_prop_trg BEFORE INSERT ON _straight_line_depreciation_d69_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d69_depr) = 7 AND (SELECT COUNT(*) FROM v_d69_depr WHERE book < 0) = 0 AND (SELECT ROUND(MIN(book), 4) FROM v_d69_depr WHERE id = 1) = 100.0 AND (SELECT ROUND(MAX(book), 4) FROM v_d69_depr WHERE id = 1) = 1000.0 AND (SELECT COUNT(*) FROM v_d69_depr a JOIN v_d69_depr b ON a.id = b.id AND b.yr = a.yr + 1 WHERE b.book > a.book) = 0) THEN RAISE(ABORT, 'property assertion failed for straight_line_depreciation_d69') END; END;
INSERT INTO _straight_line_depreciation_d69_prop VALUES (1);
