#!/usr/bin/env python3
"""Render codex@latest from the current, completely verified integration release."""

from datetime import datetime
import hashlib
import json
from pathlib import Path
import re
import subprocess

REPO = "russell-parks/codex"
TARGETS = ("aarch64-apple-darwin", "x86_64-apple-darwin", "aarch64-pc-windows-msvc", "x86_64-pc-windows-msvc", "aarch64-unknown-linux-musl", "x86_64-unknown-linux-musl")
PLATFORMS = (("macos", "arm", TARGETS[0]), ("macos", "intel", TARGETS[1]), ("linux", "arm", TARGETS[4]), ("linux", "intel", TARGETS[5]))


def output(*args):
    return subprocess.check_output(args, text=True).strip()


def api(path):
    return json.loads(output("gh", "api", f"repos/{REPO}/{path}"))


def published_snapshot(sha):
    result = subprocess.run(["gh", "api", f"repos/{REPO}/releases/tags/integration-{sha}"], capture_output=True, text=True)
    if result.returncode:
        if "(HTTP 404)" in result.stderr:
            return None
        raise RuntimeError(result.stderr.strip())
    return json.loads(result.stdout)


def validate_release(release, sha):
    if not re.fullmatch(r"[a-f0-9]{40}", sha) or release["tag_name"] != "integration-" + sha or release["target_commitish"] != sha or release["draft"] or not release["prerelease"]:
        raise RuntimeError("Published integration release does not match the branch SHA")
    assets = {a["name"]: a for a in release["assets"]}
    for target in TARGETS:
        for name in (f"codex-package-{target}.tar.gz", f"fork-release-artifact-{target}.json"):
            asset = assets[name]
            expected = f"https://github.com/{REPO}/releases/download/integration-{sha}/{name}"
            if asset["browser_download_url"] != expected or asset["size"] <= 0 or not re.fullmatch(r"sha256:[a-f0-9]{64}", asset.get("digest") or ""):
                raise RuntimeError("Invalid immutable integration asset")
    return assets


def render(sha, version, runtime_version, assets, run_url):
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+(?:[-+][a-zA-Z0-9.-]+)?", runtime_version):
        raise RuntimeError("Unexpected runtime version")
    lines = [f"# Integration source: {sha}", f"# Verified GitHub build: {run_url}", "class CodexLatest < Formula", '  desc "Codex CLI from the verified fork integration branch"', f'  homepage "https://github.com/{REPO}"', f'  version "{version}"', '  license "Apache-2.0"', '', '  livecheck do', '    skip "Promoted from verified integration builds by GitHub Actions"', '  end', '', '  keg_only "it shares the codex command with the stable fork and upstream cask"', '']
    for system in ("macos", "linux"):
        lines.append(f"  on_{system} do")
        for platform, arch, target in PLATFORMS:
            if platform == system:
                asset = assets[f"codex-package-{target}.tar.gz"]
                lines += [f"    on_{arch} do", f'      url "{asset["browser_download_url"]}"', f'      sha256 "{asset["digest"][7:]}"', "    end"]
        lines += ["  end", ""]
    lines += ['  def install', '    libexec.install "bin", "codex-package.json", "codex-path", "codex-resources"', '    bin.write_exec_script libexec/"bin/codex"', '  end', '', '  test do', '    output = shell_output("#{bin}/codex --version")', f'    assert_match "codex-cli {runtime_version}", output', '    assert_match "--worktree-name", shell_output("#{bin}/codex --help")', '    assert_match "telemetry", shell_output("#{bin}/codex telemetry --help")', '    assert_path_exists libexec/"codex-package.json"', '    assert_path_exists libexec/"bin/codex-code-mode-host"', '    assert_predicate libexec/"codex-path/rg", :executable?', '  end', 'end']
    return "\n".join(lines) + "\n"


def main():
    sha = api("branches/integration/latest")["commit"]["sha"]
    release = published_snapshot(sha)
    if release is None:
        for name in ("codex-latest.rb", "promotion.json"):
            (Path("latest-candidate") / name).unlink(missing_ok=True)
        print("Waiting for verified integration snapshot " + sha + "; keeping the installed formula")
        return
    assets = validate_release(release, sha)
    tag = api("git/ref/tags/integration-" + sha)["object"]
    if tag != {"sha": sha, "type": "commit", "url": f"https://api.github.com/repos/{REPO}/git/commits/{sha}"}:
        raise RuntimeError("Integration tag does not point to the built commit")
    manifests = []
    for target in TARGETS:
        asset = assets[f"fork-release-artifact-{target}.json"]
        raw = subprocess.check_output(["gh", "api", f"repos/{REPO}/releases/assets/{asset['id']}", "-H", "Accept: application/octet-stream"])
        if "sha256:" + hashlib.sha256(raw).hexdigest() != asset["digest"]:
            raise RuntimeError("Integration provenance checksum mismatch")
        manifest = json.loads(raw)
        if manifest["commit"] != sha or manifest["target"] != target or "upstream_tag" in manifest or {test["variant"]: test["status"] for test in manifest["smoke_tests"]} != {"codex": "passed", "codex-app-server": "passed"}:
            raise RuntimeError("Integration native provenance mismatch")
        for name, digest in manifest["assets"].items():
            if assets[name]["digest"] != "sha256:" + digest:
                raise RuntimeError("Integration package checksum differs from native provenance")
        manifests.append(manifest)
    if len({m["run_id"] for m in manifests}) != 1 or len({m["version"] for m in manifests}) != 1:
        raise RuntimeError("Integration artifacts were mixed between builds")
    run_id = int(manifests[0]["run_id"])
    build = api(f"actions/runs/{run_id}")
    if (build["head_sha"], build["head_branch"], build["path"], build["status"], build["conclusion"]) != (sha, "integration/latest", ".github/workflows/integration-artifact.yml", "completed", "success"):
        raise RuntimeError("Integration build is not complete and successful")
    response = api(f"actions/runs/{run_id}/attempts/{build['run_attempt']}/jobs?per_page=100")
    checks = {j["name"]: j for j in response["jobs"]}
    for name in ("source", "verify", *("Build and smoke-test " + t for t in TARGETS)):
        if checks.get(name, {}).get("conclusion") != "success":
            raise RuntimeError("Integration check did not pass: " + name)
    version = datetime.fromisoformat(build["created_at"].replace("Z", "+00:00")).strftime("%Y%m%d.%H%M%S")
    text = render(sha, version, manifests[0]["version"], assets, build["html_url"])
    folder = Path("latest-candidate"); folder.mkdir(exist_ok=True)
    (folder / "codex-latest.rb").write_text(text)
    record = {"source_sha": sha, "version": version, "run_id": run_id, "release_tag": release["tag_name"], "tap_base": output("git", "rev-parse", "HEAD"), "formula_sha256": hashlib.sha256(text.encode()).hexdigest()}
    (folder / "promotion.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps(record))


if __name__ == "__main__":
    main()
