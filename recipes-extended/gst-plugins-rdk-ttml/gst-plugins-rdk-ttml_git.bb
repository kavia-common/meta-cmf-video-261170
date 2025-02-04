##
## Copyright (C) 2018 Liberty Global Service B.V.
## Licensed under the MIT License
##

SUMMARY = "Gstreamer ttml plugin"
LICENSE = "LGPLv2.1"
LIC_FILES_CHKSUM = " \
	file://../COPYING;md5=6b22f96a3ddecb9141e7e611c53de1ea" \
	file://../COPYING.LGPL;md5=23c2a5e0106b99d75238986559bb5fc6" \
"
DEPENDS = "gstreamer1.0"

SRCREV = "${AUTOREV}"
SRC_URI = "${CMF_GIT_ROOT}/components/generic/gst-plugins-rdk-subtec;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH}"
S = "${WORKDIR}/git/gst-plugins-rdk-ttml"

#
# pkgconfig         - pkgconfig used in cmake (adds dependency)
# cmake             - cmake build system used
#
inherit pkgconfig cmake coverity

#
# files to be installed
#
FILES_${PN} = "${libdir}/*.so* ${libdir}/gstreamer-1.0/*"

