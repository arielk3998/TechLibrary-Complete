# Complexity Budget Template

```
Problem:
Input Size (N, M, etc.):
Time Limit / Platform:
Memory Limit:

Candidate Approaches:
1. <name>
   Time: O(...)
   Memory: O(...)
   Notes:
2. ...

Budget Table:
| Phase | Operation | Expected Count | Notes |
| --- | --- | --- | --- |
| Preprocessing |  |  |  |
| Core loop |  |  |  |
| Cleanup |  |  |  |

Risk Assessment:
- Hot path operations exceeding threshold?
- Cache pressure / locality concerns?
- Parallelization opportunities?

Decision:
Selected approach + justification.
```

Use this template in design docs and PRs so reviewers can see how the algorithm fits within contest or production SLAs.
