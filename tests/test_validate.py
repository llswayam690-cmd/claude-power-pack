"""Unit tests for the validator itself: it must reject bad manifests.

Run: python -m unittest discover -s tests
"""
import copy
import unittest
from unittest import mock

import validate


class ValidatorTests(unittest.TestCase):
    def setUp(self):
        self.good = validate.load_manifest()

    def errors_for(self, manifest, txt=None):
        rows = txt if txt is not None else [(p["name"], p["category"]) for p in manifest["plugins"]]
        with mock.patch.object(validate, "load_plugins_txt", return_value=rows):
            return validate.check_offline(manifest)

    def broken(self, mutate):
        m = copy.deepcopy(self.good)
        mutate(m["plugins"][0])
        return m

    def test_real_manifest_passes(self):
        self.assertEqual(validate.check_offline(self.good), [])

    def test_rejects_unpinned_plugin(self):
        m = self.broken(lambda p: p["source"].pop("sha"))
        self.assertTrue(any("sha" in e for e in self.errors_for(m)))

    def test_rejects_short_sha(self):
        m = self.broken(lambda p: p["source"].update(sha="325afb6"))
        self.assertTrue(any("sha" in e for e in self.errors_for(m)))

    def test_rejects_non_github_url(self):
        m = self.broken(lambda p: p["source"].update(url="http://evil.example/x.git"))
        self.assertTrue(any("url" in e for e in self.errors_for(m)))

    def test_rejects_path_traversal(self):
        m = self.broken(lambda p: p["source"].update(source="git-subdir", path="../../etc"))
        self.assertTrue(any("path" in e for e in self.errors_for(m)))

    def test_rejects_local_copy(self):
        m = self.broken(lambda p: p.update(source="./plugins/copied"))
        self.assertTrue(any("upstream" in e for e in self.errors_for(m)))

    def test_rejects_bad_name(self):
        m = self.broken(lambda p: p.update(name="Bad Name; rm -rf"))
        self.assertTrue(any("invalid name" in e for e in self.errors_for(m)))

    def test_rejects_duplicates(self):
        m = copy.deepcopy(self.good)
        m["plugins"].append(copy.deepcopy(m["plugins"][0]))
        self.assertTrue(any("duplicate" in e for e in self.errors_for(m)))

    def test_rejects_unknown_category(self):
        m = self.broken(lambda p: p.update(category="misc"))
        self.assertTrue(any("category" in e for e in self.errors_for(m)))

    def test_rejects_plugins_txt_drift(self):
        rows = [(p["name"], p["category"]) for p in self.good["plugins"]][:-1]
        self.assertTrue(any("plugins.txt" in e for e in self.errors_for(self.good, rows)))


if __name__ == "__main__":
    unittest.main()
