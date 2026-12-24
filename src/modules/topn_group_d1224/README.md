# Top-N Per Category Ranking Using DENSE_RANK Window (`topn_group_d1224`)

> Category: **Analytical SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Extracts the top-2 highest-scoring items inside every category while preserving ties consistently.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) partitioned dense ranking filter` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Returned rows strictly carry rank <= 2 per partition.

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
