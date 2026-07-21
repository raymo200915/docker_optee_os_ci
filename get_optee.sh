#!/bin/bash
#
# 1. Clone OP-TEE development environment for the specified platform
# 2. Download the cross-compile toolchain

PLAT=${1:-default}
ROOT_DIR=${2:-/root/optee}
set -e
mkdir -p ${ROOT_DIR}
cd ${ROOT_DIR}

MANIFEST_URL=https://github.com/OP-TEE/manifest.git
MANIFEST_BRANCH=
MANIFEST_FILE=${PLAT}.xml

case "${PLAT}" in
qemu_riscv64)
	# TODO: switch this back to OP-TEE/manifest.git once qemu_riscv64.xml
	# is available there. The raymo200915 manifest repo is only for
	# temporary validation of the RISC-V QEMU CI flow.
	MANIFEST_URL=https://github.com/raymo200915/optee_manifest.git
	MANIFEST_BRANCH=rp022-m2-gitlab
	MANIFEST_FILE=qemu_riscv64.xml
	;;
esac

repo init -u ${MANIFEST_URL} ${MANIFEST_BRANCH:+-b ${MANIFEST_BRANCH}} \
	-m ${MANIFEST_FILE}
repo sync -j20
cd ${ROOT_DIR}/build
make -j$(nproc) toolchains && rm -f ${ROOT_DIR}/toolchains/*.tar.xz
