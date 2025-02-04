##
## Copyright (C) 2018 Liberty Global Service B.V.
## Licensed under the MIT License
##
LICENSE = "Apache-2.0 & MIT & BSD-3-Clause"
LIC_FILES_CHKSUM = "file://../LICENSE;md5=0473dd10b9f57fa5fac085b8cc4986d7"
DEPENDS = "glib-2.0"
DEPENDS += " subttxrend-common subttxrend-socksrc subttxrend-dbus"
DEPENDS += " subttxrend-gfx subttxrend-dvbsub subttxrend-ttxt subttxrend-protocol"
DEPENDS += " subttxrend-ttml subttxrend-scte subttxrend-cc"
DEPENDS += " subttxrend-webvtt"
RDEPENDS_${PN} += " gst-plugins-rdk-subtec gst-plugins-rdk-ttml"

SRCREV = "${AUTOREV}"
SRC_URI = "${CMF_GIT_ROOT}/components/generic/subtec-app;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH}"
S = "${WORKDIR}/git/subttxrend-app"

#
# pkgconfig         - pkgconfig used in cmake (adds dependency)
# cmake             - cmake build system used
#

inherit pkgconfig cmake coverity

#
# files to be installed
#

FILES_${PN} += "${sysconfdir}/subttxrend/config.ini"
