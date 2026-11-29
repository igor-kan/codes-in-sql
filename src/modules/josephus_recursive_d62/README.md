# Recursive Josephus Elimination Survivor Position Recurrence (`josephus_recursive_d62`)

> Category: **Combinatorial Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Replays the Josephus survivor recurrence J(1) = 0 and J(n) = (J(n-1) + k) mod n to report the final one-based survivor for each configured case.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) recursive common table expression over the elimination index` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Each survivor position lies in [1, people] and exactly one survivor row is produced per case.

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
