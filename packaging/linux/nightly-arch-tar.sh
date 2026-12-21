#!/usr/bin/env bash
# Stage the NexiPDF Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.pdfcraft-nightly"
mv "$stage/bin/nexipdf" "$stage/bin/.pdfcraft-nightly/nexipdf"
cp "$here/nightly-arch-launch.sh" "$stage/bin/nexipdf"
chmod 755 "$stage/bin/nexipdf"
# Keep OCR models under share/pdfcraft-nightly so the Arch nightly package can install
# side-by-side with stable app.nexiquar.nexipdf without file conflicts on /usr/share/nexipdf.
if [[ -d "$stage/share/nexipdf" ]]; then
  mv "$stage/share/nexipdf" "$stage/share/pdfcraft-nightly"
fi
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
