# AI Usage Notes — Networking Domain

- Use AI tools only for summarizing existing RFC sections or generating troubleshooting checklists; always include links to the underlying documents.
- Never let AI draft protocol changes or speculative behavior; proposals must reference official working groups (IETF drafts, W3C, etc.).
- Sanitize packet captures before sharing with AI services. Remove IPs, auth tokens, and customer identifiers.
- When generating configs (iptables, Envoy, QUIC tunables) have a human run them in a lab environment before production.
- Record AI-assisted outputs in change tickets, including prompt, model version, and validation steps performed.
