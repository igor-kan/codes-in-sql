# Binary Population-Count Hamming Weight Accumulator (`popcount_bit_weight_d65`)

> Category: **Bit Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Repeatedly halves each integer input while accumulating the parity of the discarded low bit, then takes the maximum accumulator per row to obtain the exact Hamming weight of the binary representation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log V) recursive halving per input integer value V` |
| **Space Complexity** | `O(log V) recursion rows per input` |

## Mathematical & Safety Invariants

- Every computed population count is non-negative and never exceeds the original input value.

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
