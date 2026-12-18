# Controlled Experiment Conversion Rate and Relative Uplift (`ab_conversion_uplift_d71`)

> Category: **Product Experimentation** | Language: **SQL (ANSI / SQLite3)**

## Overview

Aggregates exposed users and conversions per experiment variant, then divides each variant conversion rate by the control baseline rate to quantify relative uplift.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped variant conversion aggregation with cross-joined control baseline` |
| **Space Complexity** | `O(V) one summary row per experiment variant` |

## Mathematical & Safety Invariants

- Control relative lift equals exactly one and every variant conversion rate lies within the unit interval.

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
