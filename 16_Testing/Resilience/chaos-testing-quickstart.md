# Chaos Testing Quickstart

**Source of truth:** https://www.gremlin.com/community/tutorials/chaos-engineering-101/

## Guardrails
- Declare blast radius, rollback button, and success metrics before every experiment.
- Never run chaos in prod without stakeholder paging + observability hooks.

## Steps
1. Form a hypothesis ("service stays >99% success during 50% CPU loss").
2. Baseline current metrics and alert thresholds.
3. Run smallest possible experiment (host, pod, AZ) and record impact.
4. Iterate by increasing magnitude/scope only after remediation.

## Playbook ideas
- CPU/memory pressure
- Dependency blackhole
- Network latency/packet loss
- Kill critical process

Document learnings + backlog items after each run.
