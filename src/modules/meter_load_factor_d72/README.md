# Utility Meter Daily Load Factor and Peak Demand Analyzer (`meter_load_factor_d72`)

> Category: **Energy Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Converts daily energy consumption into average demand over a 24-hour cycle and divides by the maximum recorded peak demand to emit each meter's load factor.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped meter consumption and peak demand aggregation` |
| **Space Complexity** | `O(M) one load summary row per utility meter` |

## Mathematical & Safety Invariants

- Load factor never exceeds one because average demand cannot surpass maximum peak demand.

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
