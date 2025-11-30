from __future__ import annotations
import os
from dataclasses import dataclass
from typing import Optional, Tuple

try:
    from PIL import Image
    import imagehash
except ImportError:  # Allow environment bootstrap before deps installed
    Image = None  # type: ignore
    imagehash = None  # type: ignore

@dataclass(frozen=True)
class ImageHashes:
    path: str
    phash: str
    dhash: str
    size_bytes: int

    def tuple(self) -> Tuple[str, str]:
        return self.phash, self.dhash


def _open_image(path: str) -> Optional["Image.Image"]:
    if Image is None:
        return None
    return Image.open(path).convert("RGB")


def compute_hashes(path: str) -> Optional[ImageHashes]:
    """Compute perceptual and difference hashes for an image path.
    Returns None if dependencies are missing or file is unreadable.
    """
    if imagehash is None or Image is None:
        return None
    try:
        img = _open_image(path)
        if img is None:
            return None
        ph = imagehash.phash(img)
        dh = imagehash.dhash(img)
        size_bytes = os.path.getsize(path)
        return ImageHashes(path=path, phash=str(ph), dhash=str(dh), size_bytes=size_bytes)
    except Exception:
        return None


def hamming_distance(a: str, b: str) -> int:
    """Compute Hamming distance between two hex hash strings."""
    # Convert hex to binary bits
    bits_a = bin(int(a, 16))[2:].zfill(len(a) * 4)
    bits_b = bin(int(b, 16))[2:].zfill(len(b) * 4)
    return sum(ch1 != ch2 for ch1, ch2 in zip(bits_a, bits_b))


def is_probable_duplicate(h1: ImageHashes, h2: ImageHashes, threshold: int = 5) -> bool:
    """Determine duplicate likelihood using Hamming distance threshold on pHash and dHash."""
    return hamming_distance(h1.phash, h2.phash) <= threshold or hamming_distance(h1.dhash, h2.dhash) <= threshold
