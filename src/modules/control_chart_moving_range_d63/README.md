# Shewhart Individuals Chart with Moving-Range Control Limits (`control_chart_moving_range_d63`)

> Category: **Quality Control Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes the individuals-chart centre line from the observation mean, the average moving range from absolute successive differences, and scaled upper and lower control limits at two-point-six-six sigma.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) lagged moving-range aggregation and integer-scaled limits` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Lower control limits never exceed upper control limits, the centre line stays between them, and every observation falls inside its series limits.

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
