# Bigram Markov Transition Probability Engine (`markov_bigram_transition_d64`)

> Category: **Sequence Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Detects every consecutive symbol pair with LEAD over each ordered stream, counts directed transitions, and normalises each source-symbol row by its outgoing transition total into a bounded probability.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) lagged LEAD pairing plus O(T) transition aggregation per stream` |
| **Space Complexity** | `O(T)` |

## Mathematical & Safety Invariants

- Every transition count never exceeds its source-symbol outgoing total and the per-source probabilities sum to one hundred when scaled.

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
