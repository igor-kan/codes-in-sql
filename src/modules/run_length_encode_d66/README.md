# Consecutive Run-Length Encoding Island Grouping Engine (`run_length_encode_d66`)

> Category: **Sequence Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Marks positions whose value differs from the previous ordered value, accumulates a running group identifier, and reports one row per consecutive run with its value, length, and bounding positions.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ordered lag comparison plus framed cumulative grouping` |
| **Space Complexity** | `O(N) marked and grouped rows` |

## Mathematical & Safety Invariants

- Every run length is at least one and the run lengths sum back to the input row count.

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
