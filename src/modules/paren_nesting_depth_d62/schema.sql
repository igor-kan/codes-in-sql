CREATE TABLE d62_parens (expr_id INTEGER NOT NULL, seq INTEGER NOT NULL, symbol TEXT NOT NULL CHECK(symbol IN ('(', ')')), PRIMARY KEY(expr_id, seq));
CREATE INDEX idx_d62_parens_expr ON d62_parens(expr_id, seq);
CREATE TABLE IF NOT EXISTS paren_nesting_depth_d62_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
