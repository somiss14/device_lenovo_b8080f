#!/bin/bash
# Materialize exported (headers_install) 3.4 UAPI headers into the Android
# build's KERNEL_OBJ/usr. Needed because we ship a prebuilt kernel: LOS 15.1's
# kernel.mk only wires INSTALLED_KERNEL_HEADERS for full kernel builds, and
# raw include/ copies trip bionic's "kernel headers from user space" guard.
# Notes: 3.4's headers_install builds scripts/unifdef itself (__headers ->
# build_unifdef); do not invoke that rule directly. INSTALL_HDR_PATH must be
# set explicitly: its default $(obj)/usr/include does not work right with O=.
set -e
S=$1; O=$2
mkdir -p "$O" "$O/kbuild"
make -C "$S" O="$O/kbuild" ARCH=arm CROSS_COMPILE=arm-linux-androideabi- \
    msm8226_defconfig >/dev/null
make -C "$S" O="$O/kbuild" ARCH=arm CROSS_COMPILE=arm-linux-androideabi- \
    INSTALL_HDR_PATH="$O" headers_install >/dev/null
