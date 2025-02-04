##
## Copyright (C) 2018 Liberty Global Service B.V.
## Licensed under the MIT License
##
SUMMARY = "Gstreamer SubTeC filters"

LICENSE = "LGPLv2.1"
LIC_FILES_CHKSUM = " \
	file://../COPYING;md5=6b22f96a3ddecb9141e7e611c53de1ea" \
	file://../COPYING.LGPL;md5=23c2a5e0106b99d75238986559bb5fc6" \
"
#PV = "${RDK_RELEASE}+git${SRCPV}"

PACKAGECONFIG[gst1] = "--enable-gstreamer1,,gstreamer1.0 gstreamer1.0-plugins-base,"
PACKAGECONFIG[gst010] = ",,gst-plugins-base gstreamer,"

PACKAGECONFIG += "${@bb.utils.contains('DISTRO_FEATURES', 'gstreamer1', 'gst1', 'gst010', d)}"

require recipes-multimedia/gstreamer/gst-plugins-package.inc

SRC_URI = "${CMF_GIT_ROOT}/components/generic/gst-plugins-rdk-subtec;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH}"
SRCREV ?= "${AUTOREV}"
S = "${WORKDIR}/git/gst-plugins-rdk-subtec"

DEPENDS += "curl libtool"
DEPENDS += " ${@bb.utils.contains('DISTRO_FEATURES', 'gstreamer1', 'gstreamer1.0', 'gstreamer', d)}"

ENABLE_GST1 = "--enable-gstreamer1=${@bb.utils.contains('DISTRO_FEATURES', 'gstreamer1', 'yes', 'no', d)}"
EXTRA_OECONF += " ${ENABLE_GST1}"

inherit autotools pkgconfig coverity

PACKAGES_DYNAMIC = "^libgst.*"

FILES_SOLIBSDEV = ""
SOLIBS = ".so"
INSANE_SKIP_${PN} += "dev-so"

FILES_${PN} += "${libdir}/gstreamer-*/*.so ${libdir}/*.so"
FILES_${PN}-dev += "${libdir}/gstreamer-*/*.la"
FILES_${PN}-dbg += "${libdir}/gstreamer-*/.debug/*"
FILES_${PN}-staticdev += "${libdir}/gstreamer-*/*.a "
#CFLAGS += "-std=gnu99"

# added by eos layer
CFLAGS += " --sysroot=${STAGING_DIR_TARGET}"
CFLAGS += "${@bb.utils.contains('MACHINE_FEATURES', 'debug', ' -DSUBTECFILTER_RUNTIME_DEBUG', '', d)}"
DEPENDS += " gstreamer1.0-plugins-base"
