# Pareto Cumulative Revenue ABC Tier Inventory Classifier (`pareto_sku_d1223`)

> Category: **Supply Chain SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Classifies SKUs into ABC revenue concentration tiers using descending cumulative revenue share.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) descending cumulative window share` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Top revenue SKU is strictly classified Class A and tail SKU Class C.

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
