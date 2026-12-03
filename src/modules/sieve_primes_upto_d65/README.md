# Recursive Sieve of Eratosthenes Prime Enumeration (`sieve_primes_upto_d65`)

> Category: **Number Theory Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Builds every integer from two through the configured upper bound in a recursive CTE and retains exactly those candidates with no smaller proper divisor, yielding the complete prime set for the range.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) trial division over the recursive integer ladder up to N` |
| **Space Complexity** | `O(N) generated candidate rows` |

## Mathematical & Safety Invariants

- Every emitted value is at least two and no emitted value has a smaller emitted divisor.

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
