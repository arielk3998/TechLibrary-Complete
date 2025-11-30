import sqlite3
from pathlib import Path
from typing import Iterable, Optional
from dataclasses import dataclass

DB_FILENAME = "family_photos.db"

@dataclass
class ImageRecord:
    id: int
    path: str
    phash: str
    dhash: str
    size_bytes: int

SCHEMA = """
CREATE TABLE IF NOT EXISTS images (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    path TEXT UNIQUE NOT NULL,
    phash TEXT NOT NULL,
    dhash TEXT NOT NULL,
    size_bytes INTEGER NOT NULL,
    added_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_images_phash ON images(phash);
CREATE INDEX IF NOT EXISTS idx_images_dhash ON images(dhash);
"""

def get_connection(db_path: Path) -> sqlite3.Connection:
    con = sqlite3.connect(db_path)
    con.row_factory = sqlite3.Row
    return con

def init_db(root: Path) -> Path:
    db_path = root / DB_FILENAME
    con = get_connection(db_path)
    with con:
        for stmt in SCHEMA.strip().split(";\n"):
            if stmt.strip():
                con.execute(stmt)
    con.close()
    return db_path

def insert_hashes(db_path: Path, path: str, phash: str, dhash: str, size_bytes: int) -> None:
    con = get_connection(db_path)
    with con:
        con.execute(
            "INSERT OR IGNORE INTO images(path, phash, dhash, size_bytes) VALUES (?, ?, ?, ?)",
            (path, phash, dhash, size_bytes),
        )
    con.close()

def fetch_all(db_path: Path) -> Iterable[ImageRecord]:
    con = get_connection(db_path)
    cur = con.execute("SELECT id, path, phash, dhash, size_bytes FROM images")
    for row in cur.fetchall():
        yield ImageRecord(**row)
    con.close()

def fetch_by_path(db_path: Path, path: str) -> Optional[ImageRecord]:
    con = get_connection(db_path)
    cur = con.execute("SELECT id, path, phash, dhash, size_bytes FROM images WHERE path = ?", (path,))
    row = cur.fetchone()
    con.close()
    return ImageRecord(**row) if row else None
