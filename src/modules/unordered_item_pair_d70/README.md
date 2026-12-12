# Unordered Distinct Item Pair Combination Generator (`unordered_item_pair_d70`)

> Category: **Combinatorial Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Generates every unordered pair of distinct items exactly once by self-joining the item relation on a strictly smaller id and concatenating the ordered item names into a single pair label.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) ordered self-join emitting each unordered pair once` |
| **Space Complexity** | `O(N^2) one row per unordered item pair` |

## Mathematical & Safety Invariants

- The pair row count equals N*(N-1)/2 and every emitted row has the first id strictly below the second.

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
