# Recursive Word Reversal Palindrome Detection Engine (`palindrome_reverse_d67`)

> Category: **Text Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Rebuilds each word character by character from its last position through a recursive CTE, then flags the word as a palindrome whenever the fully reversed string equals the original.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(L^2) recursive character append building the reversed string` |
| **Space Complexity** | `O(L) reversal rows per word of length L` |

## Mathematical & Safety Invariants

- Racecar and level are palindromes while hello reverses to olleh and is not.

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
