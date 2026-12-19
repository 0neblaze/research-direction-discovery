#!/usr/bin/env python3
"""Zero-dependency stdlib installer tests for research-direction-discovery."""
from __future__ import annotations

import os
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SKILL_NAME = "research-direction-discovery"
SHELL_INSTALLER = ROOT / "install.sh"
PS1_INSTALLER = ROOT / "install.ps1"
SH = shutil.which("bash") or shutil.which("sh")
PWSH = shutil.which("pwsh")


class InstallerTests(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory(prefix="rdd-install-test-")
        self.base = Path(self.tmp.name).resolve()

    def tearDown(self) -> None:
        self.tmp.cleanup()

    @unittest.skipIf(os.name == "nt" or SH is None, "POSIX shell required")
    def test_shell_help(self) -> None:
        r = subprocess.run([SH, str(SHELL_INSTALLER), "--help"], capture_output=True, text=True)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("Install Research Direction Discovery", r.stdout)

    @unittest.skipIf(os.name == "nt" or SH is None, "POSIX shell required")
    def test_shell_dry_run_and_local_install(self) -> None:
        dest = self.base / "skills-dest"
        r_dry = subprocess.run(
            [SH, str(SHELL_INSTALLER), "--from-local", str(ROOT), "--dest", str(dest), "--dry-run"],
            capture_output=True,
            text=True,
        )
        self.assertEqual(r_dry.returncode, 0, r_dry.stderr)
        self.assertFalse((dest / SKILL_NAME).exists())

        r_inst = subprocess.run(
            [SH, str(SHELL_INSTALLER), "--from-local", str(ROOT), "--dest", str(dest)],
            capture_output=True,
            text=True,
        )
        self.assertEqual(r_inst.returncode, 0, r_inst.stdout + r_inst.stderr)
        installed = dest / SKILL_NAME
        self.assertTrue((installed / "SKILL.md").is_file())
        self.assertTrue((installed / "LICENSE").is_file())
        self.assertTrue((installed / "agents" / "openai.yaml").is_file())

        # Second install without --force must fail cleanly
        r_dup = subprocess.run(
            [SH, str(SHELL_INSTALLER), "--from-local", str(ROOT), "--dest", str(dest)],
            capture_output=True,
            text=True,
        )
        self.assertNotEqual(r_dup.returncode, 0)

        # Reinstall with --force must succeed
        r_force = subprocess.run(
            [SH, str(SHELL_INSTALLER), "--from-local", str(ROOT), "--dest", str(dest), "--force"],
            capture_output=True,
            text=True,
        )
        self.assertEqual(r_force.returncode, 0, r_force.stdout + r_force.stderr)
        self.assertTrue((installed / "SKILL.md").is_file())

    @unittest.skipIf(PWSH is None, "pwsh not installed")
    def test_powershell_local_install(self) -> None:
        dest = self.base / "ps-dest"
        r_dry = subprocess.run(
            [PWSH, "-NoLogo", "-NoProfile", "-File", str(PS1_INSTALLER), "-FromLocal", str(ROOT), "-Destination", str(dest), "-DryRun"],
            capture_output=True,
            text=True,
        )
        self.assertEqual(r_dry.returncode, 0, r_dry.stdout + r_dry.stderr)
        self.assertFalse((dest / SKILL_NAME).exists())

        r_inst = subprocess.run(
            [PWSH, "-NoLogo", "-NoProfile", "-File", str(PS1_INSTALLER), "-FromLocal", str(ROOT), "-Destination", str(dest)],
            capture_output=True,
            text=True,
        )
        self.assertEqual(r_inst.returncode, 0, r_inst.stdout + r_inst.stderr)
        self.assertTrue((dest / SKILL_NAME / "SKILL.md").is_file())


if __name__ == "__main__":
    unittest.main()
