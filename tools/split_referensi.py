#!/usr/bin/env python3
"""Buat PDF referensi per pertemuan dari Rosen edisi ke-8.

Halaman sumber disalin apa adanya (tanpa rasterisasi), sehingga teks tetap
dapat dipilih. Rentang halaman dikelola di ``metadata/referensi_pertemuan.json``.

Memerlukan PyMuPDF: ``pip install pymupdf``.
"""
from __future__ import annotations

import argparse
import json
import time
from pathlib import Path

import fitz


ROOT = Path(__file__).resolve().parent.parent
CONFIG_PATH = ROOT / "metadata" / "referensi_pertemuan.json"
OUTPUT_DIR = ROOT / "refs" / "pertemuan"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Ekstrak halaman Rosen 8e menjadi referensi per pertemuan."
    )
    parser.add_argument(
        "--meeting", type=int, action="append", help="Nomor pertemuan; dapat diulang."
    )
    return parser.parse_args()


def ordered_unique_pages(ranges: list[dict], page_count: int) -> tuple[list[int], list[int]]:
    """Validasi rentang dan pertahankan urutan halaman sumber."""
    pages: list[int] = []
    starts: list[int] = []
    for item in ranges:
        start, end = item["pages"]
        if start < 1 or end < start or end > page_count:
            raise ValueError(f"Rentang PDF tidak sah: {start}-{end}.")
        starts.append(start)
        for page in range(start, end + 1):
            if page not in pages:
                pages.append(page)
    return pages, starts


def build_one(master: fitz.Document, meeting: dict) -> tuple[Path, int]:
    pages, starts = ordered_unique_pages(meeting["ranges"], master.page_count)
    result = fitz.open()
    for page in pages:
        result.insert_pdf(master, from_page=page - 1, to_page=page - 1)

    toc = [[1, f"{meeting['code']} - {meeting['title']}", 1]]
    for item, start in zip(meeting["ranges"], starts):
        toc.append([2, item["subsection"], pages.index(start) + 1])
    result.set_toc(toc)

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    destination = OUTPUT_DIR / meeting["output"]
    temporary = destination.with_suffix(".tmp.pdf")
    if temporary.exists():
        temporary.unlink()
    result.save(temporary, garbage=0, deflate=False)
    result.close()

    # Pada Windows, pengindeks/antivirus kadang masih mengunci PDF lama sesaat.
    for attempt in range(10):
        try:
            temporary.replace(destination)
            break
        except PermissionError:
            if attempt == 9:
                raise
            time.sleep(0.5)
    return destination, len(pages)


def main() -> None:
    args = parse_args()
    config = json.loads(CONFIG_PATH.read_text(encoding="utf-8"))
    master_path = ROOT / config["master_pdf"]
    if not master_path.is_file():
        raise FileNotFoundError(f"PDF sumber tidak ditemukan: {master_path}")

    selected = config["meetings"]
    if args.meeting:
        wanted = set(args.meeting)
        selected = [item for item in selected if item["meeting"] in wanted]
        absent = wanted - {item["meeting"] for item in selected}
        if absent:
            raise ValueError(f"Pertemuan belum dikonfigurasi: {sorted(absent)}")

    master = fitz.open(master_path)
    try:
        for meeting in selected:
            destination, count = build_one(master, meeting)
            print(f"{meeting['code']}: {count} halaman -> {destination.relative_to(ROOT)}")
    finally:
        master.close()


if __name__ == "__main__":
    main()
