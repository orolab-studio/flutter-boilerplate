#!/usr/bin/env python3
"""Architecture and no-magic-values gate.

Rules enforced on lib/ (generated l10n excluded):
- domain/ is pure Dart: no Flutter, no plugin, no data/presentation import.
- presentation/ never imports data/; data/ never imports presentation/.
- No magic numbers (except 0, 1, -1) and no magic strings outside the
  constant homes: core/constants, core/theme, core/config, *_constants.dart.
- File size: no code file over 300 lines; logic files <= 200 lines.
  Test and script files are capped at 300 lines too.
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
LIB = ROOT / "lib"
UI_LINE_LIMIT = 300
LOGIC_LINE_LIMIT = 200
ALLOWED_NUMBERS = {"0", "1", "-1", "0.0", "1.0"}
CONSTANT_HOME_PARTS = ("core/constants", "core/theme", "core/config", "lib/l10n")
NUMBER_PATTERN = re.compile(r"(?<![\w.])-?\d+(?:\.\d+)?(?![\w])")
STRING_PATTERN = re.compile(r"'(?:\\.|[^'\\])*'|\"(?:\\.|[^\"\\])*\"")
IMPORT_PATTERN = re.compile(r"^\s*(?:import|export)\s+'([^']+)'", re.M)


def is_constant_home(path):
    text = path.as_posix()
    return any(part in text for part in CONSTANT_HOME_PARTS) or path.name.endswith(
        "_constants.dart"
    )


def strip_comments(line):
    return line.split("//")[0]


def check_file(path):
    problems = []
    relative = path.relative_to(ROOT).as_posix()
    source = path.read_text(encoding="utf-8")
    lines = source.splitlines()
    is_ui = "presentation" in relative or "widgets" in relative or "/app/" in relative
    limit = UI_LINE_LIMIT if is_ui else LOGIC_LINE_LIMIT
    if len(lines) > limit:
        problems.append(f"{relative}: {len(lines)} lines exceeds limit {limit}")

    for imported in IMPORT_PATTERN.findall(source):
        if "/domain/" in relative:
            if imported.startswith(("package:flutter/", "package:material_ui/",
                                    "package:provider/", "package:shared_preferences/")):
                problems.append(f"{relative}: domain must stay pure Dart, imports {imported}")
            if "/data/" in imported or "/presentation/" in imported:
                problems.append(f"{relative}: domain imports outer layer {imported}")
        if "/presentation/" in relative and "/data/" in imported:
            problems.append(f"{relative}: presentation imports data layer {imported}")
        if "/data/" in relative and "/presentation/" in imported:
            problems.append(f"{relative}: data imports presentation layer {imported}")

    if is_constant_home(path):
        return problems

    for number, raw_line in enumerate(lines, start=1):
        line = strip_comments(raw_line).strip()
        if not line or line.startswith(("import ", "export ", "part ")):
            continue
        without_strings = STRING_PATTERN.sub("''", line)
        for match in NUMBER_PATTERN.finditer(without_strings):
            if match.group(0) not in ALLOWED_NUMBERS:
                problems.append(
                    f"{relative}:{number}: magic number {match.group(0)} "
                    f"-> name it in a constants/theme file"
                )
        for match in STRING_PATTERN.finditer(line):
            literal = match.group(0)[1:-1]
            if literal:
                problems.append(
                    f"{relative}:{number}: magic string {match.group(0)} "
                    f"-> move it to constants, config or l10n"
                )
    return problems


def main():
    dart_files = sorted(
        path for path in LIB.rglob("*.dart")
        if "app_localizations" not in path.name
    )
    problems = []
    for path in dart_files:
        problems.extend(check_file(path))
    extra_code_files = sorted(
        list((ROOT / "test").rglob("*.dart"))
        + list((ROOT / "scripts").glob("*.py"))
        + list((ROOT / "scripts").glob("*.sh"))
    )
    for path in extra_code_files:
        line_count = len(path.read_text(encoding="utf-8").splitlines())
        if line_count > UI_LINE_LIMIT:
            relative = path.relative_to(ROOT).as_posix()
            problems.append(
                f"{relative}: {line_count} lines exceeds hard cap {UI_LINE_LIMIT}"
            )
    if problems:
        print("architecture check FAILED:")
        for problem in problems:
            print(f"  {problem}")
        return 1
    print(f"architecture check passed ({len(dart_files)} Dart files)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
