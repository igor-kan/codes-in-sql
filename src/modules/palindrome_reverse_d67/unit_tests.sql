INSERT INTO d67_words VALUES (1, 'racecar'), (2, 'level'), (3, 'hello'), (4, 'a');
CREATE TEMP TABLE _palindrome_reverse_d67_chk(flag INTEGER);
CREATE TEMP TRIGGER _palindrome_reverse_d67_chk_trg BEFORE INSERT ON _palindrome_reverse_d67_chk
BEGIN SELECT CASE WHEN NOT ((SELECT is_pal FROM v_d67_pal WHERE id = 1) = 1 AND (SELECT is_pal FROM v_d67_pal WHERE id = 3) = 0 AND (SELECT reversed FROM v_d67_pal WHERE id = 3) = 'olleh' AND (SELECT COUNT(*) FROM v_d67_pal) = 4) THEN RAISE(ABORT, 'unit assertion failed for palindrome_reverse_d67') END; END;
INSERT INTO _palindrome_reverse_d67_chk VALUES (1);
