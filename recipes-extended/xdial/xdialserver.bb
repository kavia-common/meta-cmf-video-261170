SUMMARY = "DIAL Server"
DESCRIPTION = "RDK DIAL 2.1 server"

LICENSE = "Apache-2.0"
SECTION = "console/utils"
LIC_FILES_CHKSUM = "file://../LICENSE;md5=d7a8c87b0741f248c5139ca80a783231"

FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

PV = "2.1+git${SRCREV}"
S = "${WORKDIR}/git/server"

SRCREV = "${AUTOREV}"

#to match with stable2 version in comcast
SRC_URI = "${CMF_GITHUB_ROOT}/xdialserver;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MAIN_BRANCH}"

PROVIDES = "xdial"
RPROVIDES_${PN} = "xdial"

inherit pkgconfig coverity cmake

DEPENDS += "openssl c-ares curl util-linux glib-2.0 pxcore-libnode wpeframework wpeframework-clientlibraries wpeframework-interfaces iarmmgrs libxml2 libsoup-2.4 gssdp"

LDFLAGS += " -lpthread"

do_install () {
    install -d ${D}${libdir}
    install -d ${D}${includedir}

    install -m0755 ${S}/include/gdialservice.h ${D}${includedir}/
    install -m0755 ${S}/include/gdialservicecommon.h ${D}${includedir}/

    install -m0755 ${B}/libgdial-server.so ${D}${libdir}/libgdial-server.so
    ln -s libgdial-server.so ${D}${libdir}/libgdial-server.so.0
    install -m0755 ${B}/plat/libgdial-plat.so ${D}${libdir}/libgdial-plat.so
    ln -s libgdial-plat.so ${D}${libdir}/libgdial-plat.so.0
}

INHIBIT_PACKAGE_DEBUG_SPLIT = "1"

FILES_SOLIBSDEV = ""
FILES_${PN} += "${libdir}/*"
TARGET_CC_ARCH += "${LDFLAGS}"
INSANE_SKIP_${PN}-dev += "dev-deps rpaths dev-elf"
INSANE_SKIP_${PN} += "dev-deps"
