"""Check the D17 package identities in pytest and per-package colcon runs."""

import os
import re
import xml.etree.ElementTree as ET
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
BUILD_TYPES = {
    "diesel_ros_interfaces_onboard": "ament_cmake",
    "diesel_ros_interfaces_robolink": "ament_cmake",
    "diesel_proto_codec_robolink": "cmake",
}
SELECTED = os.environ.get("DIESEL_PACKAGE_UNDER_TEST")


@pytest.mark.parametrize("name", [SELECTED] if SELECTED else list(BUILD_TYPES))
def test_package_identity(name):
    package = ROOT / name
    manifest = ET.parse(package / "package.xml")
    assert manifest.findtext("name") == name
    assert manifest.findtext("export/build_type") == BUILD_TYPES[name]
    cmake = (package / "CMakeLists.txt").read_text(encoding="utf-8")
    project = re.search(r"^\s*project\s*\(\s*([^\s)]+)", cmake, re.MULTILINE)
    assert project and project.group(1) == name
