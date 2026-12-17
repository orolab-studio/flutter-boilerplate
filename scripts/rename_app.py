#!/usr/bin/env python3
"""Rename this boilerplate into a real app.

Usage:
  python3 scripts/rename_app.py --package-name my_app \
      --display-name "My App" --android-id com.acme.my_app \
      --ios-id com.acme.myApp
"""
import argparse
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
OLD_PACKAGE = "flutter_boilerplate"
OLD_ANDROID_ID = "com.example.flutter_boilerplate"
OLD_IOS_ID = "com.example.flutterBoilerplate"
TEXT_SUFFIXES = {".dart", ".yaml", ".yml", ".kts", ".xml", ".plist",
                 ".pbxproj", ".md", ".json", ".arb", ".env", ".example", ".sh"}


def replace_in_tree(old, new):
    changed = 0
    for path in ROOT.rglob("*"):
        if not path.is_file() or ".git" in path.parts or "build" in path.parts:
            continue
        if path.suffix not in TEXT_SUFFIXES and path.name not in {"Makefile"}:
            continue
        try:
            text = path.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        if old in text:
            path.write_text(text.replace(old, new), encoding="utf-8")
            changed += 1
    return changed


def move_android_package(android_id):
    kotlin_root = ROOT / "android/app/src/main/kotlin"
    old_dir = kotlin_root.joinpath(*OLD_ANDROID_ID.split("."))
    new_dir = kotlin_root.joinpath(*android_id.split("."))
    if not old_dir.exists():
        print(f"warning: {old_dir} not found, move MainActivity by hand")
        return
    new_dir.mkdir(parents=True, exist_ok=True)
    for item in old_dir.iterdir():
        shutil.move(str(item), str(new_dir / item.name))
    cursor = old_dir
    while cursor != kotlin_root and not any(cursor.iterdir()):
        cursor.rmdir()
        cursor = cursor.parent


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--package-name", required=True,
                        help="snake_case Dart package name, e.g. my_app")
    parser.add_argument("--display-name", required=True,
                        help='human app name, e.g. "My App"')
    parser.add_argument("--android-id", required=True,
                        help="e.g. com.acme.my_app")
    parser.add_argument("--ios-id", required=True,
                        help="e.g. com.acme.myApp")
    args = parser.parse_args()
    if not re.fullmatch(r"[a-z][a-z0-9_]*", args.package_name):
        print("package-name must be snake_case")
        return 2
    move_android_package(args.android_id)
    total = 0
    total += replace_in_tree(OLD_ANDROID_ID, args.android_id)
    total += replace_in_tree(OLD_IOS_ID, args.ios_id)
    total += replace_in_tree(OLD_PACKAGE, args.package_name)
    total += replace_in_tree("Flutter Boilerplate", args.display_name)
    total += replace_in_tree("Boilerplate Dev", f"{args.display_name} Dev")
    total += replace_in_tree("Boilerplate Staging", f"{args.display_name} Staging")
    print(f"renamed in {total} files")
    if shutil.which("dart"):
        subprocess.run(["dart", "fix", "--apply"], cwd=ROOT, check=False)
        subprocess.run(["dart", "format", "lib", "test"], cwd=ROOT, check=False)
        print("imports re-sorted and formatted with dart fix + dart format")
    print("next: flutter pub get && bash scripts/quality.sh")
    return 0


if __name__ == "__main__":
    sys.exit(main())
