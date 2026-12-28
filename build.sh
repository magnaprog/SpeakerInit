#!/bin/bash
# Build SpeakerInit.efi. Usage: bash build.sh [OUTPUT_DIR]. Needs clang and lld-link from LLVM.
set -euo pipefail
out=${1:-.}
mkdir -p "$out"
out=$(cd "$out" && pwd -P)
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
clang --target=x86_64-unknown-windows -ffreestanding -Os -c SpeakerInit.c -o "$work/SpeakerInit.o"
lld-link /subsystem:efi_boot_service_driver /entry:start /nodefaultlib /Brepro "/out:$out/SpeakerInit.efi" "$work/SpeakerInit.o"
echo "Built $out/SpeakerInit.efi"
