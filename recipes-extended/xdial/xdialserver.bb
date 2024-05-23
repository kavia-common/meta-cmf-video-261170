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

SRC_URI += "file://rtdial-enable-hide.patch;apply=0"
SRC_URI += "file://gdial-response-delay.patch;apply=0"
SRC_URI += "${@bb.utils.contains_any('DISTRO_FEATURES', 'wpe_r4 wpe_r4_4', 'file://0002_WPEFrameworkProtocols_Library_Changed.patch;apply=0','', d)}"
SRC_URI_append_kirkstone = " file://gdial-kirkstone-compile-error-fix.patch;apply=0"

# we need to patch the code for xdialserver
do_xdialserver_patches() {
    cd ${S}
    if [ ! -e rtdial-enable-hide_patch_applied ]; then
        if [ -f ${WORKDIR}/rtdial-enable-hide.patch ]; then
            bbnote "Patching rtdial-enable-hide.patch"
            patch -p1 < ${WORKDIR}/rtdial-enable-hide.patch
        fi

        touch rtdial-enable-hide_patch_applied
    fi

    if [ ! -e gdial-response-delay_patch_applied ]; then
        if [ -f ${WORKDIR}/gdial-response-delay.patch ]; then
            bbnote "Patching gdial-response-delay.patch"
            patch -p1 < ${WORKDIR}/gdial-response-delay.patch
        fi

        touch gdial-response-delay_patch_applied
    fi
     if [ ! -e 0002_WPEFrameworkProtocols_Library_Changed_patch_applied ]; then
         if [ -f ${WORKDIR}/0002_WPEFrameworkProtocols_Library_Changed.patch ]; then
             bbnote "Patching 0002_WPEFrameworkProtocols_Library_Changed.patch"
             patch -p1 < ${WORKDIR}/0002_WPEFrameworkProtocols_Library_Changed.patch
         fi

         touch 0002_WPEFrameworkProtocols_Library_Changed_patch_applied
     fi

     if [ ! -e gdial-kirkstone-compile-error-fix_patch_applied ]; then
         if [ -f ${WORKDIR}/gdial-kirkstone-compile-error-fix.patch ]; then
             bbnote "Patching gdial-kirkstone-compile-error-fix.patch"
             patch -p1 < ${WORKDIR}/gdial-kirkstone-compile-error-fix.patch
         fi

        touch gdial-kirkstone-compile-error-fix_patch_applied
     fi
}
addtask xdialserver_patches after do_unpack before do_configure

###Logging changes
inherit systemd syslog-ng-config-gen pkgconfig
SYSLOG-NG_FILTER = "xdial"
SYSLOG-NG_SERVICE_xdial = "xdial.service"
SYSLOG-NG_DESTINATION_xdial = "xdial.log"
SYSLOG-NG_LOGRATE_xdial = "low"

inherit systemd coverity cmake

DEPENDS += "openssl c-ares curl util-linux glib-2.0 pxcore-libnode wpeframework wpeframework-clientlibraries wpeframework-interfaces iarmmgrs libxml2 libsoup-2.4 gssdp"

DIAL_INSTALL_PREFIX = "/usr/share/xdial"

do_install () {
    install -d ${D}${DIAL_INSTALL_PREFIX}
    install -d ${D}${systemd_unitdir}/system

    install -m0755 ${S}/plat/scripts/startXdial.sh ${D}${DIAL_INSTALL_PREFIX}
    install -m0755 ${S}/plat/scripts/restartXdial_onAddressChange.sh ${D}${DIAL_INSTALL_PREFIX}
    install -m 0644 ${S}/plat/scripts/xdial.service ${D}${systemd_unitdir}/system
    install -m0755 ${B}/plat/libgdial-plat.so ${D}${DIAL_INSTALL_PREFIX}
    install -m0755 ${B}/gdial-server ${D}${DIAL_INSTALL_PREFIX}
}

INHIBIT_PACKAGE_DEBUG_SPLIT = "1"

SYSTEMD_SERVICE_${PN} = "xdial.service"
SYSTEMD_AUTO_ENABLE = "enable"

FILES_${PN} += "${systemd_unitdir}/system/*"
FILES_${PN} += "${DIAL_INSTALL_PREFIX}/*"
#FILES_${PN} += "${libdir}/*"
TARGET_CC_ARCH += "${LDFLAGS}"

