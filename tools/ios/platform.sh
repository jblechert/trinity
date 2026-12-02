# SPDX-FileCopyrightText: 2026 Janis Blechert <janis@blechert.at>
# SPDX-License-Identifier: BSD-3-Clause
#
# The iOS platform to build for, sourced by build-deps.sh and build-app.sh.
# IOS_PLATFORM is "device" (the default, arm64) or "simulator" (arm64 as well, for the simulator on Apple Silicon
# Macs, which is what services like Appetize run). QT_IOS_VARIANT is the name of the matching Qt for iOS package.

IOS_PLATFORM="${IOS_PLATFORM:-device}"
case "$IOS_PLATFORM" in
    device)
        IOS_SYSROOT=iphoneos
        IOS_ARCH=arm64
        IOS_OPENSSL_TARGET=ios64-xcrun
        IOS_VERSION_MIN_FLAG=-mios-version-min
        QT_IOS_VARIANT=device
        ;;
    simulator)
        IOS_SYSROOT=iphonesimulator
        IOS_ARCH=arm64
        IOS_OPENSSL_TARGET=iossimulator-arm64-xcrun
        IOS_VERSION_MIN_FLAG=-mios-simulator-version-min
        QT_IOS_VARIANT=simulator_arm64
        ;;
    *)
        echo "IOS_PLATFORM must be device or simulator, not $IOS_PLATFORM" >&2
        exit 1
        ;;
esac
# the minimum iOS version supported by Qt, used where Qt's toolchain file doesn't set it (OpenSSL)
IOS_DEPLOYMENT_TARGET=18.0
