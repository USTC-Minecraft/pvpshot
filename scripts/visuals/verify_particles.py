"""Verify the offline visual patch with an operator-supplied JAR and JDK 25."""

import argparse
import hashlib
from pathlib import Path
import re
import subprocess
import tempfile
import zipfile

TOOL = Path(__file__).with_name("ReduceParticles.java")
TARGET = "pvpshot/weapon/WeaponSystems.class"
ORIGINAL = "cd4d727b4a23cbf0303648c2346436a5586b9a7cb58c9f91ed0b581603f7a480"

# Compare javap's resolved operands independently of the Class-File API transformer.
EXPECTED = {
    ("tickSmg", 391): ("ldc2_w double 3.0d", "ldc2_w double 6.0d"),
    ("fireShotgun", 369): ("ldc2_w double 2.0d", "ldc2_w double 6.0d"),
    ("updateStrike", 402): ("bipush 48", "bipush 10"),
    ("updateStrike", 446): ("bipush 32", "bipush 8"),
    ("updateStrike", 500): ("bipush 8", "bipush 2"),
    ("updateStrike", 735): ("bipush 25", "bipush 8"),
}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def disassemble(jar):
    return subprocess.check_output(
        ["javap", "-p", "-c", "-classpath", str(jar), "pvpshot.weapon.WeaponSystems"],
        text=True,
    ).splitlines()


def check_pair(original, reduced):
    require(hashlib.sha256(original.read_bytes()).hexdigest() == ORIGINAL, "Wrong input")
    with zipfile.ZipFile(original) as a, zipfile.ZipFile(reduced) as b:
        require(a.namelist() == b.namelist(), "JAR entry list changed")
        diff = [name for name in a.namelist() if a.read(name) != b.read(name)]
        require(diff == [TARGET], f"Unexpected changed entries: {diff}")

    method = None
    changes = {}
    for old, new in zip(disassemble(original), disassemble(reduced), strict=True):
        if header := re.match(r"^  .*? (\w+)\(.*\);$", old):
            method = header.group(1)
        if old == new:
            continue
        left, right = old.split(":", 1), new.split(":", 1)
        require(left[0] == right[0] and len(left) == len(right) == 2, f"Unexpected diff: {old}")
        key = (method, int(left[0]))
        require(key not in changes, f"Duplicate change at {key}")
        changes[key] = tuple(
            " ".join(re.sub(r"#\d+\s+// ", "", op).split()) for op in (left[1], right[1])
        )
    require(changes == EXPECTED, f"Unexpected instruction changes: {changes}")


def check_refusal(src, dest, reason):
    result = subprocess.run(
        ["java", str(TOOL), str(src), str(dest)], capture_output=True, text=True
    )
    require(result.returncode != 0 and reason in result.stderr, f"Expected refusal: {reason}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original", type=Path)
    parser.add_argument("candidate", type=Path, nargs="?", help="Also check this deployable copy")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp) / "visual.jar"
        subprocess.run(["java", str(TOOL), str(args.original), str(out)], check=True)
        check_pair(args.original, out)
        if args.candidate:
            check_pair(args.original, args.candidate)
            require(out.read_bytes() == args.candidate.read_bytes(), "Different build output")
        other = Path(tmp) / "repeat.jar"
        check_refusal(out, other, "Unsupported or already patched")
        require(not other.exists(), "Rejected input left an artifact")
        other.write_bytes(b"keep")
        check_refusal(args.original, other, "FileAlreadyExistsException")
        require(other.read_bytes() == b"keep", "Existing output was overwritten")
    print("PASS: only six visual operands changed, other entries identical, refusal checks passed")


if __name__ == "__main__":
    main()
