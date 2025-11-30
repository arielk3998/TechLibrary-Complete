import click
from pathlib import Path
from . import database
from .scanner import scan, summarize_duplicates
from .scanner import scan_fast

@click.group()
def cli():
    """Family Photos duplicate detection CLI."""

@cli.command("init-db")
@click.argument("root", type=click.Path(path_type=Path))
def init_db_cmd(root: Path):
    db_path = database.init_db(root)
    click.echo(f"Initialized database at {db_path}")

@cli.command("scan")
@click.argument("root", type=click.Path(path_type=Path))
@click.option("--threshold", default=5, show_default=True, help="Hamming distance threshold")
@click.option("--json", is_flag=True, help="Output machine-readable JSON summary")
@click.option("--out", type=click.Path(path_type=Path), help="Write JSON report to file")
def scan_cmd(root: Path, threshold: int, json: bool, out: Path | None):
    db_path = root / database.DB_FILENAME
    if not db_path.exists():
        database.init_db(root)
    groups = scan(root, db_path, duplicate_threshold=threshold)
    summary = summarize_duplicates(groups)
    if json or out is not None:
        import json as _json
        payload = {
            "summary": [{"base": base, "count": count} for base, count in summary],
            "groups": [{"base": base, "items": items} for base, items in groups.items()],
            "threshold": threshold,
            "mode": "standard",
        }
        text = _json.dumps(payload)
        if out is not None:
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_text(text, encoding="utf-8")
            click.echo(f"Wrote JSON report to {out}")
        else:
            click.echo(text)
    else:
        for base, count in summary:
            click.echo(f"{base} -> {count} probable duplicates")
        if not summary:
            click.echo("No duplicates detected.")

@cli.command("scan-fast")
@click.argument("root", type=click.Path(path_type=Path))
@click.option("--threshold", default=5, show_default=True, help="Hamming distance threshold")
@click.option("--json", is_flag=True, help="Output machine-readable JSON summary")
@click.option("--out", type=click.Path(path_type=Path), help="Write JSON report to file")
def scan_fast_cmd(root: Path, threshold: int, json: bool, out: Path | None):
    """Optimized scan using BK-tree for large directories."""
    db_path = root / database.DB_FILENAME
    if not db_path.exists():
        database.init_db(root)
    groups = scan_fast(root, db_path, duplicate_threshold=threshold)
    summary = summarize_duplicates(groups)
    if json or out is not None:
        import json as _json
        payload = {
            "summary": [{"base": base, "count": count} for base, count in summary],
            "groups": [{"base": base, "items": items} for base, items in groups.items()],
            "threshold": threshold,
            "mode": "fast",
        }
        text = _json.dumps(payload)
        if out is not None:
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_text(text, encoding="utf-8")
            click.echo(f"Wrote JSON report to {out}")
        else:
            click.echo(text)
    else:
        for base, count in summary:
            click.echo(f"{base} -> {count} probable duplicates")
        if not summary:
            click.echo("No duplicates detected.")

@cli.command("groups")
@click.argument("root", type=click.Path(path_type=Path))
def groups_cmd(root: Path):
    db_path = root / database.DB_FILENAME
    if not db_path.exists():
        click.echo("Database not initialized. Run: family-photos init-db <root>")
        return
    # Simple raw output; enhancement: group retrieval with SQL similarity index
    con = database.get_connection(db_path)
    cur = con.execute("SELECT COUNT(*) as c FROM images")
    total = cur.fetchone()[0]
    click.echo(f"Indexed images: {total}")
    con.close()

if __name__ == "__main__":  # pragma: no cover
    cli()
