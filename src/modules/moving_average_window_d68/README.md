# Trailing Three-Point Moving Average Window (`moving_average_window_d68`)

> Category: **Time Series Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes a trailing three-point moving average over a strictly ordered numeric series using a bounded window frame, exposing the smoothed value alongside each original observation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) sliding window aggregation over an ordered series` |
| **Space Complexity** | `O(N) result rows with bounded frame state` |

## Mathematical & Safety Invariants

- Windowed averages stay within the observed value range and an increasing series always has an average no larger than its current value.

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
