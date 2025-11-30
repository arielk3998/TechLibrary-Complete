# Geometry Kernel Reference

## Primitives
- **Point / Vector** – store as double/long double; overload `+ - *` and dot/cross.
- **Orientation test** – `sgn(cross(b-a, c-a))`; handle EPS comparisons.
- **Line segment intersection** – implement robust orientation-based check plus bounding box test.
- **Projection** – project point onto line using dot products and squared length.

## Tips
- Centralize `EPS = 1e-9` and `equals(a, b)` helper to avoid inconsistent comparisons.
- Normalize angles to `[0, 2π)` and use `atan2` carefully.
- Provide integer-only fallback for lattice problems to avoid precision drift.
- Annotate complexity per operation and expected numerical stability.
