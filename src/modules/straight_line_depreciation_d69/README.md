# Straight-Line Asset Depreciation Schedule Projector (`straight_line_depreciation_d69`)

> Category: **Accounting Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Projects a full year-by-year straight-line depreciation schedule by recursively subtracting the fixed annual charge (cost minus salvage divided by life) until the asset reaches salvage value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(L) recursive annual book value projection for asset life L` |
| **Space Complexity** | `O(L) schedule rows per asset` |

## Mathematical & Safety Invariants

- Book value decreases monotonically, never falls below salvage, and terminates exactly at salvage value after the final year.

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
