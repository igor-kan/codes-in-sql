# Run-Length Encoding via Windowed Gaps-and-Islands Segmentation (`rle_gaps_islands_d63`)

> Category: **Sequence Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Detects symbol transitions with LAG over each ordered stream, numbers the resulting contiguous runs, and reports the encoded symbol, run length, and start and end positions of every island.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) lag marker detection and cumulative run numbering` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Run lengths are positive, end positions never precede start positions, and encoded lengths sum to the event count.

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
