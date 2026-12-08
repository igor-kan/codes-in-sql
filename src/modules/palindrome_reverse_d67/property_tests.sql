CREATE TEMP TABLE _palindrome_reverse_d67_prop(flag INTEGER);
CREATE TEMP TRIGGER _palindrome_reverse_d67_prop_trg BEFORE INSERT ON _palindrome_reverse_d67_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_pal WHERE is_pal = 1) = 3 AND (SELECT COUNT(*) FROM v_d67_pal) = 4 AND (SELECT COUNT(*) FROM v_d67_pal WHERE length(reversed) <> length(word)) = 0) THEN RAISE(ABORT, 'property assertion failed for palindrome_reverse_d67') END; END;
INSERT INTO _palindrome_reverse_d67_prop VALUES (1);
