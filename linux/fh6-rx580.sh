#!/usr/bin/env bash
# FH6 Polaris feature-level compatibility profile for Proton / VKD3D-Proton.
set -euo pipefail

if (( $# == 0 )) || [[ ${1-} == --help ]]; then
    printf '%s\n' \
        'Steam launch options (replace the path):' \
        'bash "/home/YOU/FH6-Polaris-Linux-v0.1.1/linux/fh6-rx580.sh" %command%' \
        '' \
        'Optional environment variables:' \
        '  FH6_RX580_LOG is retired. Diagnostic file logging is disabled.' \
        '  FH6_RX580_DEVICE="RX 580"   Filter Vulkan devices by name substring.' \
        '' \
        'Pass the complete Proton/Steam launch command, not a bare Windows EXE.'
    exit 0
fi
if [[ $1 == -- ]]; then shift; fi
if (( $# == 0 )); then
    printf 'Missing launch command after --.\n' >&2
    exit 2
fi

# Use VKD3D's feature-level override instead of a Windows proxy DLL. Do not add
# separate shader-model, mesh-shader, enhanced-barrier or VRAM spoofing.
export VKD3D_FEATURE_LEVEL=12_1

if [[ -n ${FH6_RX580_DEVICE-} ]]; then
    export VKD3D_FILTER_DEVICE_NAME="$FH6_RX580_DEVICE"
fi
# Old Steam options may still request unbounded logs. Keep this launch quiet.
unset FH6_RX580_LOG PROTON_LOG PROTON_LOG_DIR VKD3D_DEBUG VKD3D_LOG_FILE

# Preserve argument boundaries and the launch command's signals / exit status.
exec "$@"
