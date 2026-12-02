#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Janis Blechert <janis@blechert.at>
# SPDX-License-Identifier: BSD-3-Clause
#
# Install Qt for iOS from the Qt online repository, for the platform in IOS_PLATFORM (see platform.sh).
# Since Qt 6.12, Qt for iOS comes in separate packages for devices, the arm64 simulator and the x86_64 simulator,
# which aqtinstall (and so install-qt-action) can't install yet. The matching desktop Qt for the host tools
# still has to be installed separately, e.g. with install-qt-action, into <dir>/<version>/macos.
#
# Usage: tools/ios/install-qt.sh <version> <dir> [<module>...]
# Installs into <dir>/<version>/ios, e.g. tools/ios/install-qt.sh 6.12.1 ~/Qt qtpositioning qtlocation
# Needs curl, python3 and 7z (or 7zz).
set -euo pipefail

VERSION="$1"
DIR="$2"
shift 2
MODULES=("$@")
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=platform.sh
. "$HERE/platform.sh"

REPO_BASE="${QT_REPOSITORY:-https://download.qt.io/online/qtsdkrepository}/mac_x64/ios"
version_id="${VERSION//./}"
DEST="$DIR/$VERSION/ios"
DOWNLOADS="$DIR/downloads"
mkdir -p "$DEST" "$DOWNLOADS"

sevenzip="$(command -v 7zz || command -v 7z || true)"
if [ -z "$sevenzip" ]; then
    echo "7z or 7zz is needed to extract Qt" >&2
    exit 1
fi

# some modules live in repositories of their own, e.g. qtlocation in qt6_6121_simulator_arm64_qtlocation
repositories=("qt6_${version_id}_${QT_IOS_VARIANT}")
for module in "${MODULES[@]}"; do
    if [ "$module" = qtlocation ] || [ "$module" = qt3d ]; then
        repositories+=("qt6_${version_id}_${QT_IOS_VARIANT}_${module}")
    fi
done

for repository in "${repositories[@]}"; do
    url="$REPO_BASE/qt6_${version_id}/$repository"
    echo "== $repository"
    curl -sfSL --retry 3 "$url/Updates.xml" -o "$DOWNLOADS/$repository-Updates.xml"
    # one line per archive: <package name> <archive file name>, of the base package and the requested modules
    python3 - "$DOWNLOADS/$repository-Updates.xml" "$version_id" "$QT_IOS_VARIANT" "${MODULES[@]}" <<'EOF' > "$DOWNLOADS/$repository-archives.txt"
import sys
import xml.etree.ElementTree as ET

updates, version_id, variant, modules = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
wanted = {f"qt.qt6.{version_id}.qtforios.{variant}"}
wanted |= {f"qt.qt6.{version_id}.addons.{module}.ios_{variant}" for module in modules}
for package in ET.parse(updates).getroot().iter("PackageUpdate"):
    name = package.findtext("Name")
    if name not in wanted:
        continue
    version = package.findtext("Version")
    for archive in (package.findtext("DownloadableArchives") or "").split(","):
        archive = archive.strip()
        # the documentation isn't needed for building
        if archive and not archive.startswith("qtdoc-"):
            print(name, version + archive)
EOF
    if [ ! -s "$DOWNLOADS/$repository-archives.txt" ]; then
        echo "!! nothing to install from $repository" >&2
        exit 1
    fi
    while read -r package archive; do
        file="$DOWNLOADS/$archive"
        if [ ! -f "$file" ]; then
            echo "   $archive"
            curl -sfSL --retry 3 "$url/$package/$archive" -o "$file.tmp"
            expected="$(curl -sfSL --retry 3 "$url/$package/$archive.sha1")"
            actual="$(shasum -a 1 "$file.tmp" | cut -d' ' -f1)"
            if [ "$expected" != "$actual" ]; then
                echo "!! checksum mismatch for $archive: expected $expected, got $actual" >&2
                rm -f "$file.tmp"
                exit 1
            fi
            mv "$file.tmp" "$file"
        fi
        "$sevenzip" x -y -bd -o"$DEST" "$file" > /dev/null
    done < "$DOWNLOADS/$repository-archives.txt"
done

# all requested modules have to be there, a missing one would only show up as a CMake error much later
installed="$(for repository in "${repositories[@]}"; do cat "$DOWNLOADS/$repository-archives.txt"; done)"
for module in "${MODULES[@]}"; do
    if ! grep -q "addons\.$module\.ios_" <<< "$installed"; then
        echo "!! module $module not found for $QT_IOS_VARIANT" >&2
        exit 1
    fi
done
echo "Qt $VERSION for iOS ($QT_IOS_VARIANT) installed in $DEST"
