#!/bin/bash
# Generate bsd/kern/on7put_payload.h for the on7put root installer (xnu 0194):
# libon7gl (Mesa panfrost EAGLContext for CoreAnimation) and libOSMesa go into
# the root on boot when on7put=1. Runs in dxb/xnu after the xnu clone.
set -eu
REPO=$(cd "$(dirname "$0")/../.." && pwd)
python3 "$REPO/tools/on7put-payload.py" bsd/kern/on7put_payload.h "on7gpu-$(git -C "$REPO" rev-parse --short HEAD)" \
  /usr/local/bin/libon7gl.dylib="$REPO/gpu/bin/libon7gl.dylib",0755,z \
  /usr/lib/libOSMesa.8.dylib="$REPO/gpu/lib/libOSMesa.8.dylib",0755,z
