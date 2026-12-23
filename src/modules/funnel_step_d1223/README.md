# Ordered Sequential Three-Stage Conversion Funnel Engine (`funnel_step_d1223`)

> Category: **Product Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Counts users progressing through stage 1 -> stage 2 -> stage 3 requiring strictly non-decreasing event timestamps.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) monotonic timestamp stage joins` |
| **Space Complexity** | `O(U)` |

## Mathematical & Safety Invariants

- Converted counts satisfy stage3 <= stage2 <= stage1 identically.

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
