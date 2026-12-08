# Overlapping Closed Interval Merge Union Sweep (`interval_merge_overlap_d66`)

> Category: **Interval Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Orders closed intervals by start point, tracks the running maximum previous end, opens a new merged group whenever a start exceeds it, and emits each merged union with its component count.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ordered running-maximum end sweep with grouped merge` |
| **Space Complexity** | `O(N) ordered and grouped rows` |

## Mathematical & Safety Invariants

- Every merged interval satisfies start <= end and merged component counts sum to the input row count.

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
