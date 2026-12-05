"""Regression checks for integration formula provenance."""

import copy
import importlib.util
from pathlib import Path
import unittest

spec = importlib.util.spec_from_file_location("update_latest", Path(__file__).with_name("update-codex-latest.py"))
latest = importlib.util.module_from_spec(spec)
spec.loader.exec_module(latest)


class IntegrationFormulaTests(unittest.TestCase):
    def setUp(self):
        self.sha = "a" * 40
        self.release = {"tag_name": "integration-" + self.sha, "target_commitish": self.sha, "draft": False, "prerelease": True, "assets": []}
        for target in latest.TARGETS:
            for name in (f"codex-package-{target}.tar.gz", f"fork-release-artifact-{target}.json"):
                self.release["assets"].append({"name": name, "size": 1, "digest": "sha256:" + "b" * 64, "browser_download_url": f"https://github.com/{latest.REPO}/releases/download/integration-{self.sha}/{name}"})

    def test_complete_immutable_release_is_accepted(self):
        self.assertEqual(len(latest.validate_release(self.release, self.sha)), 12)

    def test_other_source_draft_or_stable_release_is_rejected(self):
        for field, value in (("target_commitish", "c" * 40), ("draft", True), ("prerelease", False)):
            with self.subTest(field=field), self.assertRaises(RuntimeError):
                latest.validate_release({**self.release, field: value}, self.sha)

    def test_unpinned_asset_url_or_digest_is_rejected(self):
        for changes in ({"browser_download_url": "https://example.com/download"}, {"digest": None}, {"size": 0}):
            release = copy.deepcopy(self.release)
            release["assets"][0].update(changes)
            with self.subTest(changes=changes), self.assertRaises(RuntimeError):
                latest.validate_release(release, self.sha)

    def test_missing_platform_cannot_generate_a_formula(self):
        self.release["assets"].pop()
        with self.assertRaises(KeyError):
            latest.validate_release(self.release, self.sha)


if __name__ == "__main__":
    unittest.main()
