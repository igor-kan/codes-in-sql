INSERT INTO d62_parens VALUES (1,1,'('),(1,2,'('),(1,3,')'),(1,4,'('),(1,5,')'),(1,6,')'),(2,1,'('),(2,2,'('),(2,3,'('),(2,4,')'),(2,5,')'),(2,6,')'),(3,1,'('),(3,2,')'),(3,3,')'),(3,4,'(');
CREATE TEMP TABLE _paren_nesting_depth_d62_chk(flag INTEGER);
CREATE TEMP TRIGGER _paren_nesting_depth_d62_chk_trg BEFORE INSERT ON _paren_nesting_depth_d62_chk
BEGIN SELECT CASE WHEN NOT ((SELECT max_depth FROM v_d62_parens_summary WHERE expr_id=2) = 3 AND (SELECT final_balance FROM v_d62_parens_summary WHERE expr_id=1) = 0) THEN RAISE(ABORT, 'unit assertion failed for paren_nesting_depth_d62') END; END;
INSERT INTO _paren_nesting_depth_d62_chk VALUES (1);
