from __future__ import annotations
import os
from pathlib import Path
from typing import List, Dict, Tuple
from .hashing import compute_hashes, is_probable_duplicate, ImageHashes, hamming_distance
from . import database

EXCLUDE_EXT = {".db", ".json", ".md"}
IMAGE_EXT = {".jpg", ".jpeg", ".png", ".bmp", ".gif", ".tiff", ".webp"}


def iter_image_files(root: Path) -> List[Path]:
    results: List[Path] = []
    for dirpath, _dirnames, filenames in os.walk(root):
        for name in filenames:
            p = Path(dirpath) / name
            ext = p.suffix.lower()
            if ext in EXCLUDE_EXT:
                continue
            if ext in IMAGE_EXT:
                results.append(p)
    return results


def scan(root: Path, db_path: Path, duplicate_threshold: int = 5) -> Dict[str, List[str]]:
    """Scan directory tree, compute hashes, store them, and return groups of probable duplicates."""
    duplicates: Dict[str, List[str]] = {}
    files = iter_image_files(root)
    hash_list: List[ImageHashes] = []
    for fp in files:
        h = compute_hashes(str(fp))
        if not h:
            continue
        database.insert_hashes(db_path, h.path, h.phash, h.dhash, h.size_bytes)
        hash_list.append(h)
    # Compare pairwise (O(n^2)); retained for reference after BK-tree optimization
    for i, a in enumerate(hash_list):
        for b in hash_list[i + 1:]:
            if is_probable_duplicate(a, b, threshold=duplicate_threshold):
                key = a.path
                duplicates.setdefault(key, []).append(b.path)
    return duplicates


def summarize_duplicates(groups: Dict[str, List[str]]) -> List[Tuple[str, int]]:
    return sorted(((k, len(v)) for k, v in groups.items()), key=lambda x: x[1], reverse=True)


# --- BK-tree implementation for faster approximate matching on pHash ---

class BKTree:
    """Simple BK-tree for approximate matching of hex pHash strings."""

    class Node:
        def __init__(self, value: str, payload: ImageHashes) -> None:
            self.value: str = value
            self.payload: list[ImageHashes] = [payload]
            self.children: dict[int, BKTree.Node] = {}

    def __init__(self) -> None:
        self.root: BKTree.Node | None = None

    def add(self, value: str, payload: ImageHashes) -> None:
        if self.root is None:
            self.root = BKTree.Node(value, payload)
            return
        node = self.root
        while True:
            d = hamming_distance(value, node.value)
            if d == 0:
                node.payload.append(payload)
                return
            child = node.children.get(d)
            if child is None:
                node.children[d] = BKTree.Node(value, payload)
                return
            node = child

    def search(self, value: str, max_distance: int) -> list[ImageHashes]:
        if self.root is None:
            return []
        results: list[ImageHashes] = []
        stack: list[BKTree.Node] = [self.root]
        while stack:
            node = stack.pop()
            d = hamming_distance(value, node.value)
            if d <= max_distance:
                results.extend(node.payload)
            lo = d - max_distance
            hi = d + max_distance
            for dist, child in node.children.items():
                if lo <= dist <= hi:
                    stack.append(child)
        return results


def scan_fast(root: Path, db_path: Path, duplicate_threshold: int = 5) -> Dict[str, List[str]]:
    """Optimized scan using BK-tree on pHash values to reduce comparisons."""
    files = iter_image_files(root)
    hash_list: List[ImageHashes] = []
    tree = BKTree()
    for fp in files:
        h = compute_hashes(str(fp))
        if not h:
            continue
        database.insert_hashes(db_path, h.path, h.phash, h.dhash, h.size_bytes)
        hash_list.append(h)
        tree.add(h.phash, h)
    duplicates: Dict[str, List[str]] = {}
    for h in hash_list:
        candidates = tree.search(h.phash, duplicate_threshold)
        for other in candidates:
            if h.path == other.path:
                continue
            if is_probable_duplicate(h, other, threshold=duplicate_threshold):
                duplicates.setdefault(h.path, []).append(other.path)
    return duplicates
