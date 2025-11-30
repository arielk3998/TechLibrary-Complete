# Algorithm Testing Harness

## Components
- **Generator** – produces random and adversarial inputs with seed logging.
- **Oracle** – brute-force or alternative implementation for correctness comparison.
- **Comparator** – diffs outputs and captures mismatches into `failures/seed-<n>.txt`.
- **Profiler** – records runtime and peak memory using `/usr/bin/time -v` or language-specific tooling.

## Usage
```
python harness.py --solution bin/main --oracle bin/brute --generator scripts/gen_random.py --trials 10000 --timeout 2s
```

## Best practices
- Store representative seeds and failing cases in version control.
- Tag harness runs in CI to block merges on regression.
- Capture environment metadata (compiler, flags, commit SHA) for reproducibility.
