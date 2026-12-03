# Taxicab Multi-Representation Cube-Sum Detector (`taxicab_cube_pair_sums_d65`)

> Category: **Recreational Number Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Enumerates every unordered pair of positive integers within the configured bound, sums both cubes, and reports only the sums that admit at least two distinct unordered representations.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) unordered cube-pair join grouped by resulting sum` |
| **Space Complexity** | `O(N^2) pair aggregate rows` |

## Mathematical & Safety Invariants

- Every reported cube sum has at least two representations and every representation count is at least two.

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
