# Solar Plant Capacity Factor and Peak Output Ratio (`solar_capacity_factor_d73`)

> Category: **Renewable Energy Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Rolls up hourly solar generation against installed nameplate capacity to compute capacity factor percentage and peak-to-capacity ratio per plant.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped generation and nameplate capacity aggregation per solar plant` |
| **Space Complexity** | `O(P) one performance summary row per solar plant` |

## Mathematical & Safety Invariants

- Capacity factor and peak output ratio never exceed one hundred percent of installed capacity.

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
