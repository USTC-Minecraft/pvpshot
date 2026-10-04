#!/usr/bin/env python3
"""Validate source without running generators or contacting a server."""

import argparse
import ast
import json
from pathlib import Path
import re
import subprocess
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
IGNORED = {".git", ".venv", "venv", "__pycache__", "build", "dist", "runtime", ".gradle"}
PRIVATE_PATH = re.compile(r"/(?:Users|home)/[A-Za-z0-9_.-]+/")
IPV4 = re.compile(r"(?<![\w.])(?:\d{1,3}\.){3}\d{1,3}(?![\w.])")
FORBIDDEN_SUFFIXES = {".mca", ".mcc", ".dat", ".dat_old", ".log", ".jfr", ".hprof", ".class"}
FORBIDDEN_NAMES = {"ops.json", "usercache.json", "whitelist.json", "session.lock", ".DS_Store"}


def source_files():
    for path in sorted(ROOT.rglob("*")):
        if path.is_file() and not any(part in IGNORED for part in path.relative_to(ROOT).parts):
            yield path


def check(require_fabric=False):
    errors = []
    counts = {"files": 0, "python": 0, "json": 0, "java": 0, "markdown": 0}
    for path in source_files():
        rel = path.relative_to(ROOT)
        counts["files"] += 1
        if path.is_symlink():
            errors.append(f"{rel}: symlink in source export")
        if path.stat().st_size > 8 * 1024 * 1024:
            errors.append(f"{rel}: file exceeds the 8 MiB source limit")
        if path.name in FORBIDDEN_NAMES or path.suffix in FORBIDDEN_SUFFIXES:
            errors.append(f"{rel}: runtime/private artifact")
        if path.suffix in {".jar", ".zip"} and path.name != "gradle-wrapper.jar":
            errors.append(f"{rel}: compiled/archive artifact")
        if path.suffix == ".java":
            counts["java"] += 1
        if path.suffix in {".nbt", ".png", ".jar"}:
            continue
        try:
            text = path.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            errors.append(f"{rel}: unexpected non-UTF-8 file")
            continue
        try:
            if path.suffix == ".py":
                ast.parse(text, filename=str(rel))
                counts["python"] += 1
            elif path.suffix in {".json", ".mcmeta"}:
                json.loads(text)
                counts["json"] += 1
        except (SyntaxError, json.JSONDecodeError) as error:
            errors.append(f"{rel}: {error}")
        if PRIVATE_PATH.search(text):
            errors.append(f"{rel}: private absolute home path")
        for match in IPV4.finditer(text):
            if match.group() not in {"127.0.0.1", "0.0.0.0"}:
                errors.append(f"{rel}: IPv4 deployment address; use a placeholder")
                break
        if re.search(r"-----BEGIN (?:RSA |OPENSSH |EC )?PRIVATE KEY-----", text):
            errors.append(f"{rel}: private-key header")
        if re.search(r"\b(?:ghp_|github_pat_)[A-Za-z0-9_]{20,}", text):
            errors.append(f"{rel}: possible GitHub credential")
        if path.suffix == ".properties":
            for line in text.splitlines():
                if line.lstrip().startswith("#") or "=" not in line:
                    continue
                key, value = line.split("=", 1)
                if re.search(r"password|secret|token", key, re.IGNORECASE) and value.strip():
                    errors.append(f"{rel}: nonempty credential property: {key}")
        if path.suffix == ".md":
            counts["markdown"] += 1
            for destination in re.findall(r"\]\(([^)]+)\)", text):
                destination = destination.strip().strip("<>")
                url = urlsplit(destination)
                if url.scheme or destination.startswith("#") or not url.path:
                    continue
                target = (path.parent / unquote(url.path)).resolve()
                if not target.is_relative_to(ROOT) or not target.exists():
                    errors.append(f"{rel}: broken/outside relative link: {destination}")
        if path.suffix in {".sh", ".command"}:
            result = subprocess.run(["bash", "-n", str(path)], capture_output=True, text=True)
            if result.returncode:
                errors.append(f"{rel}: shell syntax error: {result.stderr.strip()}")
    for pack in ("pvpshot", "ustc_pvp"):
        if not (ROOT / "legacy" / pack / "pack.mcmeta").is_file():
            errors.append(f"legacy/{pack}: missing pack.mcmeta")
    if require_fabric:
        module = ROOT / "fabric"
        has_build = any((module / n).is_file() for n in ["build.gradle", "build.gradle.kts"])
        if not has_build or not (module / "src/main/resources/fabric.mod.json").is_file():
            errors.append("fabric: original Gradle project has not been imported")
    print(json.dumps({"counts": counts, "errors": errors}, ensure_ascii=False, indent=2))
    return 1 if errors else 0


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--require-fabric", action="store_true")
    raise SystemExit(check(parser.parse_args().require_fabric))
