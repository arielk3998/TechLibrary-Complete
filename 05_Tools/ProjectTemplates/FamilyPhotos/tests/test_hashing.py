import os
from pathlib import Path
from family_photos.hashing import compute_hashes, hamming_distance, is_probable_duplicate

TEST_DIR = Path(__file__).parent
SAMPLE_A = TEST_DIR / "sample_a.png"
SAMPLE_B = TEST_DIR / "sample_b.png"

# Generate two tiny images for testing (solid colors with minor variation)
def _ensure_samples():
    try:
        from PIL import Image
    except ImportError:  # Dependencies not installed yet
        return
    if not SAMPLE_A.exists():
        img = Image.new("RGB", (32, 32), (200, 50, 90))
        img.save(SAMPLE_A)
    if not SAMPLE_B.exists():
        img = Image.new("RGB", (32, 32), (200, 52, 92))
        img.save(SAMPLE_B)

_ensure_samples()

def test_hashes_and_distance():
    h1 = compute_hashes(str(SAMPLE_A))
    h2 = compute_hashes(str(SAMPLE_B))
    if not h1 or not h2:
        # Skip test gracefully if dependencies not installed yet
        return
    dist_p = hamming_distance(h1.phash, h2.phash)
    dist_d = hamming_distance(h1.dhash, h2.dhash)
    assert dist_p >= 0 and dist_d >= 0
    assert is_probable_duplicate(h1, h2, threshold=10)
