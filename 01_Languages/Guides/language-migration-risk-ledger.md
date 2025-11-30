# Language Migration Risk Ledger

Track risks when moving services between languages or major versions.

## Ledger fields
```
Service:
Source Language / Version:
Target Language / Version:
Drivers:
Blocking Dependencies:
Perf Budget:
Owner:
Review Date:
Risk Rating (1-5):
Mitigations:
```

## Risk categories
- **Runtime parity** – garbage collection model, threading, async semantics.
- **Library gaps** – missing SDKs, cloud clients, frameworks.
- **Operational impact** – paging rotation skills, build system updates.
- **Security** – loss of memory safety, new attack surface.

## Governance
- Ledger stored in `_MATRIX/GAP_ANALYSIS.md` appendix with review comments.
- No migration closes without SRE + Architecture sign-off recorded here.
