# Device Telemetry Availability and SLA Compliance Rollup (`device_uptime_availability_d72`)

> Category: **Reliability Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Aggregates minute-level device telemetry into uptime ratios and flags each device against a 99 percent availability service-level target.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped telemetry minute accounting with conditional status sums` |
| **Space Complexity** | `O(D) one availability row per monitored device` |

## Mathematical & Safety Invariants

- Availability equals one minus the observed downtime fraction and always lies between zero and one.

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
