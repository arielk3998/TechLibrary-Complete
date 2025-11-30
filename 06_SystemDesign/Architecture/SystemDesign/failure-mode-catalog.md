# Failure Mode Catalog

## Purpose
Document recurring failure scenarios so incident response, chaos testing, and design reviews stay grounded in reality.

## Template fields
- **ID** (e.g., FM-API-001)
- **Description** (single sentence)
- **Trigger** (config drift, dependency outage, thundering herd)
- **Blast radius** (services, customers, data affected)
- **Detection** (alert, metric, log pattern)
- **Mitigation** (automated failover, manual playbook)
- **Owner** (team responsible)

## Workflow
1. Capture during postmortems or threat modeling exercises.
2. Store catalog in YAML/JSON so automation can pick it up for tabletop drills.
3. Review quarterly; retire entries once architecture changes eliminate the fault.

## Tooling
- Link to chaos scenarios (Gremlin, k6, Litmus) referencing catalog IDs.
- Integrate with incident management tools to auto-populate failure metadata.

## Metrics
- % of Sev-1 incidents mapped to known failure modes.
- Time-to-mitigation for cataloged vs. novel incidents.
