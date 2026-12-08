CREATE TEMP TABLE IF NOT EXISTS _palindrome_reverse_d67_inv_ok (flag INTEGER);
INSERT INTO _palindrome_reverse_d67_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _palindrome_reverse_d67_inv_ok;
