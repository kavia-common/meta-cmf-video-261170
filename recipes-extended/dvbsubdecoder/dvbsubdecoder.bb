##
## Copyright (C) 2018 Liberty Global Service B.V.
## Licensed under the MIT License
##
SUMMARY = "DVB Subtitles Decoder Library"
LICENSE = "Apache-2.0 & MIT & BSD-3-Clause"
LIC_FILES_CHKSUM = "file://../LICENSE;md5=0473dd10b9f57fa5fac085b8cc4986d7"
DEPENDS = "subttxrend-common"

SRCREV = "${AUTOREV}"
SRC_URI = "${CMF_GIT_ROOT}/components/generic/subtec-app;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH}"
S = "${WORKDIR}/git/dvbsubdecoder"

#
# pkgconfig         - pkgconfig used in cmake (adds dependency)
# cmake             - cmake build system used
#

inherit pkgconfig cmake coverity
