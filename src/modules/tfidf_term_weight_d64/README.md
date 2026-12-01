# Term Frequency Inverse Document Frequency Weighting Engine (`tfidf_term_weight_d64`)

> Category: **Text Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Aggregates term frequencies per document, derives inverse document frequency from the number of documents containing each term, and multiplies both scaled factors into an exact integer relevance weight.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) per-document frequency aggregation joined to O(T) document-frequency counts` |
| **Space Complexity** | `O(N + T)` |

## Mathematical & Safety Invariants

- A term appearing in more documents always carries a smaller inverse document frequency than a rarer term, and every emitted weight is strictly positive.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `schema.sql` | Stage 01 |
| `errors.sql` | Stage 02 |
| `views.sql` | Stage 03 |
| `core.sql` | Stage 04 |
| `validation.sql` | Stage 05 |
| `fast_path.sql` | Stage 06 |
| `concurrent.sql` | Stage 07 |
| `invariants.sql` | Stage 08 |
| `unit_tests.sql` | Stage 09 |
| `property_tests.sql` | Stage 10 |
| `benchmark.sql` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
cat schema.sql errors.sql views.sql core.sql validation.sql fast_path.sql concurrent.sql invariants.sql unit_tests.sql property_tests.sql benchmark.sql | sqlite3 :memory:
```

---
© 2026 Igor Kan
