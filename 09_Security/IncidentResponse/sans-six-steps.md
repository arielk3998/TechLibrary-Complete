# SANS Six-Step Incident Response Cheat Sheet

1. **Preparation**
   - Maintain contact tree, tooling access, runbooks.
   - Pre-stage IR VMs, forensics accounts, log retention >90 days.
2. **Identification**
   - Triage SIEM alerts, confirm indicators, capture volatile data.
   - Classify severity (SEV1-4) and impacted assets.
3. **Containment**
   - Short-term: isolate hosts, revoke credentials, block IOCs.
   - Long-term: patch systems, deploy new network ACLs, enable additional logging.
4. **Eradication**
   - Remove malware, wipe persistence hooks, rotate secrets, verify patched binaries.
5. **Recovery**
   - Restore services carefully, monitor for reinfection, run regression tests.
6. **Lessons Learned**
   - Within 5 business days run postmortem, capture RCA, assign follow-up tasks, feed improvements into GOLDEN_RULES.

## Metrics
- MTTD, MTTR, dwell time, % incidents with complete evidence package.
- Track compliance with notification SLAs where applicable.
