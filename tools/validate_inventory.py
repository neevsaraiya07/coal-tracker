#!/usr/bin/env python3
"""Validate a supplier inventory CSV before loading rows into Coal Tracker.

Expected header: coal_grade,location,quantity
Run: python tools/validate_inventory.py path/to/inventory.csv
"""
import csv
import sys
from decimal import Decimal, InvalidOperation
from pathlib import Path

REQUIRED = {"coal_grade", "location", "quantity"}


def validate(path: Path) -> int:
    errors = 0
    with path.open(newline="", encoding="utf-8-sig") as stream:
        reader = csv.DictReader(stream)
        missing = REQUIRED - set(reader.fieldnames or [])
        if missing:
            print("Missing columns: " + ", ".join(sorted(missing)))
            return 1
        for line, row in enumerate(reader, start=2):
            problems = []
            if not (row.get("coal_grade") or "").strip():
                problems.append("coal_grade is empty")
            if not (row.get("location") or "").strip():
                problems.append("location is empty")
            try:
                amount = Decimal((row.get("quantity") or "").strip())
                if not amount.is_finite() or amount < 0:
                    problems.append("quantity must be a finite non-negative number")
            except InvalidOperation:
                problems.append("quantity must be numeric")
            if problems:
                errors += 1
                print(f"Row {line}: " + "; ".join(problems))
    print(f"Checked {reader.line_num - 1} inventory rows; {errors} invalid.")
    return 1 if errors else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Usage: python tools/validate_inventory.py inventory.csv")
    raise SystemExit(validate(Path(sys.argv[1])))
