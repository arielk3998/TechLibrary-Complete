# FamilyPhotos Duplicate Detection Template

_Scope: Local image ingestion, perceptual hashing (pHash + dHash), duplicate grouping, SQLite catalog, optional Rust acceleration, future Tauri UI._

| Asset | Path | Purpose |
| --- | --- | --- |
| Python Package | `family_photos/` | Core hashing, scanning, CLI |
| CLI Entry | `family_photos/cli.py` | Command-line interface (init-db, scan, groups) |
| Rust Module (stub) | `rust/` | Future performance (native hashing / BK-tree) |
| Tests | `tests/` | Quality & regression checks |
| Scripts | `scripts/` | Operational helpers (sample run, future automation) |
| Project Config | `pyproject.toml` | Dependencies & thresholds |

## Mission & Outcomes
- Provide a fast, extensible baseline for image duplicate detection.
- Enable incremental optimization (Rust, better similarity indexing) without rewriting Python logic.
- Guarantee traceability to TechLibrary matrices for AI-assisted navigation.

**Success looks like:**
- First scan completes and produces duplicate groups for similar files.
- SQLite catalog persists hashes and metadata for re-use.
- CLI operations return deterministic output for given threshold.

## Directory Layout
| Path | Purpose | Key Inputs | Outputs | Update Cadence |
| --- | --- | --- | --- | --- |
| `family_photos/hashing.py` | pHash + dHash computation | Pillow, imagehash | Hash objects | As libs update |
| `family_photos/scanner.py` | Tree walk + duplicate logic | File system, hashing module | Duplicate groups dict | Feature-driven |
| `family_photos/database.py` | SQLite schema & persistence | Hash records | `family_photos.db` | On schema changes |
| `family_photos/cli.py` | User commands | Modules + Click | Terminal output | As commands expand |
| `rust/src/lib.rs` | Native perf hooks | TBD (image libs) | FFI functions | Optimization cycles |
| `tests/test_hashing.py` | Hash function validation | hashing module | Test report | Each release |

## Pipelines & Dependencies
- **Upstream:** TechLibrary `_MATRIX/FUNCTION_LOOKUP.md` entries for perceptual hashing & file traversal.
- **Downstream:** Future Tauri desktop wrapper, reporting/dashboard modules.
- **Automation Hooks:** Planned quality script for pHash threshold drift; manifest-driven resource updates will add sample corpora.

## Usage Recipes
1. **Initialize database**
   - Steps: `python -m family_photos.cli init-db <image_root>`.
   - Validation: Confirm `family_photos.db` created with `images` table.
2. **Scan for duplicates**
   - Steps: `python -m family_photos.cli scan <image_root> --threshold 5`.
   - Validation: Review output lines; inspect DB row count.
3. **Fast scan with JSON export**
   - Steps: `python -m family_photos.cli scan-fast <image_root> --threshold 5 --json --out report.json`.
   - Validation: Inspect `report.json` structure; load in Tauri UI skeleton.
3. **List catalog summary**
   - Steps: `python -m family_photos.cli groups <image_root>`.
   - Validation: Ensure indexed count matches expected file total.

## AI Tags
AI_TAGS: [image-hashing, duplicate-detection, perceptual-hash, sqlite, python, rust-future]

## Roadmap (Excerpt)
| Milestone | Description | Status |
| --- | --- | --- |
| Basic hashing | pHash + dHash + CLI | Complete |
| Rust FFI | Optimize heavy comparisons | Planned |
| BK-tree index | Accelerate similarity search | Complete (in Python) |
| Tauri UI | Cross-platform review interface | Planned |
| Batch export | Generate duplicate reports | Complete (`--out`) |

## References
- `_MATRIX/CODE_PATTERNS.md` (Perceptual Image Dedupe Flow)
- `_MATRIX/FUNCTION_LOOKUP.md` (image/media operations section)
- `_META/RESOURCE_MANIFEST.json` (add corpora for benchmarking)

## Validation & Quality
- Threshold sanity: start with 5; adjust only with benchmark evidence.
- All hash insertions use `INSERT OR IGNORE` to avoid duplicate DB rows.
- Test suite will evolve to include probability metrics & collision checks.

## License
Internal reference template; embed proper license header when externalizing.
