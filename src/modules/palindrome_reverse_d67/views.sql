CREATE VIEW v_d67_pal AS WITH RECURSIVE r(id, word, rev, i) AS (SELECT id, word, '', length(word)
FROM d67_words
UNION ALL SELECT id, word, rev || substr(word, i, 1), i - 1
FROM r
WHERE i > 0) SELECT id, word, rev AS reversed, (CASE WHEN word = rev THEN 1 ELSE 0 END) AS is_pal
FROM r
WHERE i = 0;
INSERT OR IGNORE INTO palindrome_reverse_d67_meta VALUES ('module', 'palindrome_reverse_d67');
