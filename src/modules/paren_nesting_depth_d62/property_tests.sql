CREATE TEMP TABLE _paren_nesting_depth_d62_prop(flag INTEGER);
CREATE TEMP TRIGGER _paren_nesting_depth_d62_prop_trg BEFORE INSERT ON _paren_nesting_depth_d62_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d62_parens_summary WHERE min_depth > final_balance OR max_depth < final_balance OR max_depth < 0) = 0 AND (SELECT COUNT(*) FROM v_d62_parens_summary) = (SELECT COUNT(DISTINCT expr_id) FROM d62_parens)) THEN RAISE(ABORT, 'property assertion failed for paren_nesting_depth_d62') END; END;
INSERT INTO _paren_nesting_depth_d62_prop VALUES (1);
