# Race Detection Lab

## Objective
Provide a repeatable harness for validating thread safety claims before code reaches production.

## Lab setup
- Provision a dedicated CI job that runs nightly with sanitizers enabled (TSan, Go `-race`, Swift Concurrency sanitizer).
- Enable deterministic schedulers when available (`loom` for Rust, `tokio::test(flavor = "current_thread")`).
- Configure `stress-ng`, `rr`, or `chaos-mesh` to inject context switches and CPU throttling.

## Test design
- Write minimal repros around shared structures; avoid hitting databases or external services.
- Run tests in tight loops (≥10k iterations) with randomized yield points to maximize interleavings.
- Capture metrics: number of detected races, execution time, highest stack depth recorded.

## Reporting
- Publish HTML/text reports summarizing detected races, stack traces, and offending files.
- File tickets automatically with links to the sanitizer output and reproduction steps.

## Remediation
- Require fixes within 2 business days for blocking races; for flaky warnings, capture root cause analysis and mitigation plan.
- When mitigations land, rerun the lab to confirm the sanitizer becomes quiet and link the report to the ticket.
