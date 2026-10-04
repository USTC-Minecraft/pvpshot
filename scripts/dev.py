#!/usr/bin/env python3
"""Local development commands. Never deploys or modifies a played world."""

import argparse
import os
from pathlib import Path
import subprocess
import sys
import zipfile

ROOT = Path(__file__).resolve().parents[1]
LEGACY = ROOT / "legacy"
SUITES = ["weapons", "modes", "rifle", "field", "protection", "balance", "revision8"]


def run(*args):
    subprocess.run([str(arg) for arg in args], cwd=ROOT, check=True)


def runtime_arguments(parser):
    parser.add_argument("--java-home", type=Path, default=os.environ.get("PVP_JAVA_HOME"))
    parser.add_argument("--server-jar", type=Path, default=os.environ.get("PVP_SERVER_JAR"))


def agent(args):
    if args.java_home is None or args.server_jar is None:
        raise SystemExit(
            "Provide --java-home and --server-jar, or PVP_JAVA_HOME and PVP_SERVER_JAR."
        )
    args.java_home = args.java_home.expanduser().resolve()
    args.server_jar = args.server_jar.expanduser().resolve()
    if not (args.java_home / "bin/javac").is_file() or not args.server_jar.is_file():
        raise SystemExit("JDK javac or the supplied server JAR does not exist.")
    output = ROOT / "build/agent"
    run(
        sys.executable,
        LEGACY / "server_protection/build.py",
        "--java-home",
        args.java_home,
        "--server-jar",
        args.server_jar,
        "--output",
        output,
    )
    return output / "pvpshot-protection-26.2.jar"


def datapacks():
    run(sys.executable, ROOT / "scripts/check_repository.py")
    output = ROOT / "build/datapacks"
    output.mkdir(parents=True, exist_ok=True)
    for name in ["pvpshot", "ustc_pvp"]:
        source = LEGACY / name
        target = output / f"{name}-26.2.zip"
        temporary = target.with_suffix(".zip.tmp")
        with zipfile.ZipFile(temporary, "w", zipfile.ZIP_DEFLATED) as archive:
            for path in sorted(source.rglob("*")):
                if path.is_file() and path.name != ".DS_Store":
                    archive.write(path, path.relative_to(source))
        with zipfile.ZipFile(temporary) as archive:
            if archive.testzip() is not None:
                raise SystemExit(f"CRC check failed: {temporary}")
        temporary.replace(target)
        print(target.relative_to(ROOT))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("check", help="Check source without running generators")
    commands.add_parser("datapacks", help="Package the checked-in datapack snapshot")
    runtime_arguments(commands.add_parser("agent", help="Compile the legacy Java agent"))
    test = commands.add_parser("test", help="Run one official-engine test suite")
    runtime_arguments(test)
    test.add_argument("--suite", required=True, choices=SUITES)
    args = parser.parse_args()
    if args.command == "check":
        run(sys.executable, ROOT / "scripts/check_repository.py")
    elif args.command == "datapacks":
        datapacks()
    elif args.command == "agent":
        agent(args)
    elif args.command == "test":
        compiled = agent(args)
        run(
            sys.executable,
            LEGACY / "tests/run_gametests.py",
            "--java-home",
            args.java_home,
            "--server-jar",
            args.server_jar,
            "--work-dir",
            ROOT / "build/tests" / args.suite,
            "--suite",
            args.suite,
            "--protection-agent",
            compiled,
        )


if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError as error:
        raise SystemExit(error.returncode) from error
