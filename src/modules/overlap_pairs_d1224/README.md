# Interval Overlap Self-Join Conflict Detection View (`overlap_pairs_d1224`)

> Category: **Scheduling SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Detects all distinct conflicting booking pairs sharing any positive time overlap on the same resource.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) half-open range intersection join` |
| **Space Complexity** | `O(K)` |

## Mathematical & Safety Invariants

- Pair keys satisfy a_id < b_id avoiding duplicate mirrors and self-conflicts.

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
