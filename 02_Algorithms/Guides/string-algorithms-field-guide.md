# String Algorithms Field Guide

| Task | Recommended Tools | Complexity | Notes |
| --- | --- | --- | --- |
| Pattern search | KMP / Z-function | O(n+m) | Precompute prefix function; store failure links. |
| Substring queries | Suffix array + LCP | O(n log n) build / O(1) RMQ query | Use Kasai for LCP; store RMQ for LCP queries. |
| Dynamic string matching | Aho-Corasick | O(total length) | Document failure transitions & dictionary size. |
| Palindromes | Manacher | O(n) | Handles odd/even centers simultaneously. |
| Hashing | Rolling hash / polynomial hash | O(1) compare | Use double hashing to reduce collisions. |
| Edit distance | DP / bitset optimization | O(nm) or O(nm / w) | Use bitset for small alphabets. |

## Implementation notes
- Normalize encoding (UTF-8 vs ASCII) and case folding before processing.
- Provide modular arithmetic guidelines for hashing (mod primes, base selection).
- Keep sample test cases (empty string, repeated prefix, unicode) in harness.
