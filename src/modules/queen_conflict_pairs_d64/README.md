# N-Queens Attack Conflict Pair Auditor (`queen_conflict_pairs_d64`)

> Category: **Recreational Combinatorial Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Joins each board's queens against every higher-indexed queen and counts attacking pairs that share a row, share a column, or lie on a shared diagonal, reporting both conflicts and total pairs.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K^2) self-join attack test across every unordered queen pair per board` |
| **Space Complexity** | `O(K^2) pair evaluation stream` |

## Mathematical & Safety Invariants

- Conflict pairs never exceed the total unordered pairs and a valid non-attacking placement reports exactly zero conflicts.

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
