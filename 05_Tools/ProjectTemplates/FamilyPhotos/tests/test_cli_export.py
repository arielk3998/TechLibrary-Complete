from pathlib import Path
import json
import tempfile
from click.testing import CliRunner

from family_photos.cli import cli


def _make_images(root: Path):
    from PIL import Image, ImageFilter

    img1 = Image.new("RGB", (128, 128), color=(200, 100, 50))
    img1.save(root / "base.png")

    img2 = img1.copy().filter(ImageFilter.BLUR)
    img2.save(root / "base_blur.png")

    img3 = Image.new("RGB", (128, 128), color=(10, 200, 10))
    img3.save(root / "different.png")


def test_scan_fast_json_export_roundtrip(tmp_path: Path):
    runner = CliRunner()
    _make_images(tmp_path)

    # init-db
    res1 = runner.invoke(cli, ["init-db", str(tmp_path)])
    assert res1.exit_code == 0, res1.output

    # export report
    report = tmp_path / "report.json"
    res2 = runner.invoke(
        cli,
        [
            "scan-fast",
            str(tmp_path),
            "--threshold",
            "5",
            "--json",
            "--out",
            str(report),
        ],
    )
    assert res2.exit_code == 0, res2.output
    assert report.exists(), "report.json not created"

    data = json.loads(report.read_text("utf-8"))
    assert isinstance(data.get("summary"), list)
    assert isinstance(data.get("groups"), list)
    assert isinstance(data.get("threshold"), int)
    assert data.get("mode") == "fast"
    # At least one group expected due to blur variant
    assert any(item.get("count", 0) > 0 for item in data.get("summary", []))
