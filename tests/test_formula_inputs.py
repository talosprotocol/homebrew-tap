import re
import unittest
from pathlib import Path

FORMULAS = Path(__file__).resolve().parents[1] / "Formula"


class TestFormulaInputs(unittest.TestCase):
    def test_shared_contracts_revision(self):
        revisions = set()
        for name in ("sdk", "gateway", "ucp"):
            text = (FORMULAS / f"talos-{name}.rb").read_text()
            sources = re.findall(r'^ +system .*"install", "(git\+[^"]+)"', text, re.M)
            self.assertEqual(len(sources), 1, name)
            match = re.fullmatch(
                r"git\+https://github\.com/talosprotocol/talos-contracts\.git@"
                r"([0-9a-f]{40})#subdirectory=python", sources[0]
            )
            self.assertIsNotNone(match, name)
            revisions.add(match.group(1))
        self.assertEqual(len(revisions), 1)

    def test_ucp_mcp_version(self):
        text = (FORMULAS / "talos-ucp.rb").read_text()
        specs = re.findall(r'^ +system .*"install", "(mcp[^"]*)"', text, re.M)
        self.assertEqual(len(specs), 1)
        self.assertRegex(specs[0], r"^mcp==\d+\.\d+\.\d+$")

    def test_archive_checksums(self):
        for name in ("talos", "talos-sdk", "talos-gateway", "talos-ucp", "talos-tui"):
            text = (FORMULAS / f"{name}.rb").read_text()
            self.assertRegex(text, r'(?m)^  sha256 "[0-9a-f]{64}"$', name)
