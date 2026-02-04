#!/bin/bash
set -e -u -o pipefail

PROJECT_DIR="$(pwd)"
OHOS_SDK="$HOME/Library/OpenHarmony/Sdk/18/native"
OHOS_LLVM="$OHOS_SDK/llvm"
OHOS_CC="$OHOS_LLVM/bin/clang"
OHOS_AR="$OHOS_LLVM/bin/llvm-ar"
OHOS_SYSROOT="$OHOS_SDK/sysroot"



# 确保 target 和 sysroot 正确
export CC="$OHOS_CC"
export COMMON_FLAGS="--target=aarch64-linux-ohos --sysroot=$OHOS_SYSROOT"


export CFLAGS="--target=aarch64-linux-ohos --sysroot=$OHOS_SYSROOT -D_GNU_SOURCE -D__MUSL__"
export LDFLAGS="--target=aarch64-linux-ohos --sysroot=$OHOS_SYSROOT -static"
q
CC="$OHOS_CC" AR="$OHOS_AR" STATIC=1 make -e -j$(nproc)

make -e -j4