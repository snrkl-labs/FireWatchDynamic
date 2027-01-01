#!/usr/bin/env bash
# build_face.sh — build one face variant (terms.md Face Variants) from a scratch copy of the working tree.
#
#   tooling/build_face.sh <fire|beach|combo> <out.pbw>
#
# fire  BigFireWatch Dynamic   (FireWatch scenes only; the appstore face, UUID unchanged since v0.01.00)
# beach BigBeachWatch Dynamic  (BeachWatch scenes only)
# combo both scene sets with a Scene setting (a test face; not published)
#
# Rewrites the scratch package.json from tooling/faces.json (uuid, displayName, only that variant's scene
# and overlay resources) and src/pkjs/face.js (tells the settings page which face it is), then builds with
# FWD_FACE=<face> (wscript -> FWD_FACE_FIRE / FWD_FACE_BEACH; combo defines neither). A plain `pebble build`
# builds BigFireWatch Dynamic's code with every resource; use this script for the published faces.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
FACE="${1:?usage: build_face.sh <fire|beach|combo> <out.pbw>}"; OUT="$(realpath -m "${2:?usage: build_face.sh <face> <out.pbw>}")"
S="$(mktemp -d)"; trap 'rm -rf "$S"' EXIT
(cd "$REPO" && git ls-files -co --exclude-standard -z | tar --null -T - -cf -) | tar -x -C "$S"
python3 - "$S" "$FACE" "$REPO/tooling/faces.json" <<'PY'
import json, sys
s, face, faces = sys.argv[1], sys.argv[2], json.load(open(sys.argv[3]))
if face not in faces or face.startswith('_'): sys.exit(f'BUILD_FACE FAIL: unknown face {face}')
v = faces[face]; p = f'{s}/package.json'; pkg = json.load(open(p))
pkg['pebble']['uuid'] = v['uuid']; pkg['pebble']['displayName'] = v['displayName']
def keep(name):
    beach = name.startswith('BEACH_')
    fire = not beach and (name.startswith('SCENE_') or name.startswith('OVERLAY_'))
    return not ((beach and 'beach' not in v['sets']) or (fire and 'fire' not in v['sets']))
pkg['pebble']['resources']['media'] = [m for m in pkg['pebble']['resources']['media'] if keep(m['name'])]
json.dump(pkg, open(p, 'w'), indent=4, ensure_ascii=False)
if face != 'combo':  # strip lines marked FWD-COMBO-ONLY (test-face settings) from the store faces
    import re
    for f in ('src/pkjs/config.html', 'src/pkjs/index.js'):
        t = open(f'{s}/{f}').read()
        t = re.sub(r'<!-- FWD-COMBO-ONLY-START.*?<!-- FWD-COMBO-ONLY-END -->\n', '', t, flags=re.S)
        t = '\n'.join(l for l in t.split('\n') if 'FWD-COMBO-ONLY' not in l)
        open(f'{s}/{f}', 'w').write(t)
open(f'{s}/src/pkjs/face.js', 'w').write(f"// Written by tooling/build_face.sh.\nmodule.exports = '{face}';\n")
print(f"{face}: {v['displayName']} {v['uuid']}, {len(pkg['pebble']['resources']['media'])} resources")
PY
(cd "$S" && FWD_FACE="$FACE" DISPLAY="${DISPLAY:-:99}" pebble build > build.log 2>&1) \
  || { echo "BUILD_FACE FAIL: $FACE build"; grep -E ' error' "$S/build.log" | head -20; tail -5 "$S/build.log"; exit 1; }
cp "$S"/build/*.pbw "$OUT"
cp "$S/build.log" "${OUT%.pbw}.build.log"; chmod 600 "${OUT%.pbw}.build.log"
echo "wrote $OUT ($(stat -c %s "$OUT") B, resources emery $(unzip -p "$OUT" emery/app_resources.pbpack | wc -c) B, gabbro $(unzip -p "$OUT" gabbro/app_resources.pbpack | wc -c) B)"
