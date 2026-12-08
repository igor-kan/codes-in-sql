# Recursive Binary Set-Bit Population Count Walker (`binary_popcount_d67`)

> Category: **Bitmap Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Repeatedly halves each input value while accumulating its low bit, then reports the maximum running count as the exact number of set bits in its binary representation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log V) recursive halving with remainder accumulation per value` |
| **Space Complexity** | `O(log V) recursion rows per value` |

## Mathematical & Safety Invariants

- Thirteen has three set bits and two hundred fifty five has eight.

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
