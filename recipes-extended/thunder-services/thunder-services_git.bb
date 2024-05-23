SUMMARY = "WPE Framework common plugins"
LICENSE = "Apache-2.0"

LIC_FILES_CHKSUM = "${@bb.utils.contains('DISTRO_FEATURES', 'wpe_r4_4', "file://LICENSE;md5=5af0d167017273075d866c98a6159659",bb.utils.contains('DISTRO_FEATURES', 'wpe_r4', "file://LICENSE;md5=47b1321b4411e96bb5aeb94521850d43","file://LICENSE;md5=39fb5e7bc6aded7b6d2a5f5aa553425f", d), d)}"

PR = "${@bb.utils.contains('DISTRO_FEATURES', 'wpe_r4_4',"R4_4",bb.utils.contains('DISTRO_FEATURES', 'wpe_r4',"R4","r1",d),d)}"

SRC_URI = "${@bb.utils.contains('DISTRO_FEATURES', 'wpe_r4_4',"git://github.com/rdkcentral/ThunderNanoServices.git;protocol=git;branch=R4_4;name=thunderservices", bb.utils.contains('DISTRO_FEATURES', 'wpe_r4',"git://github.com/rdkcentral/ThunderNanoServices.git;protocol=git;branch=R4;name=thunderservices", "git://github.com/rdkcentral/ThunderNanoServices.git;protocol=https;branch=master;name=thunderservices", d), d)}"

# revision: Nov 27, 2020
SRCREV = "${@bb.utils.contains('DISTRO_FEATURES', 'wpe_r4_4', "7359213c037f686b30ad201d9a342bd6e77bbc92",bb.utils.contains('DISTRO_FEATURES', 'wpe_r4', "34bd4787b612412a29322c569125b07cf8cb341e","86491ccac40461606e2798c7a743ede9b06a835b", d), d)}"

SRCREV_FORMAT = "thunderservices"

DEPENDS = "wpeframework wpeframework-interfaces wpeframework-tools-native"

# ----------------------------------------------------------------------------
require recipes-extended/wpe-framework/include/wpeframework-plugins.inc
include recipes-extended/rdkservices/include/remotecontrol.inc
include include/firmwarecontrol.inc

# ----------------------------------------------------------------------------
PACKAGECONFIG ?= " \
    sharedlibs \
"

PACKAGECONFIG[bluetoothcontrol] = "-DPLUGIN_BLUETOOTH=ON -DPLUGIN_BLUETOOTH_AUTOSTART=true,-DPLUGIN_BLUETOOTH=OFF,,bluez5"
PACKAGECONFIG[bluetoothremote]  = "-DPLUGIN_BLUETOOTHREMOTECONTROL=ON -DPLUGIN_BLUETOOTHREMOTECONTROL_AUTOSTART=true,-DPLUGIN_BLUETOOTHREMOTECONTROL=OFF,"
PACKAGECONFIG[sharedlibs]       = "-DBUILD_SHARED_LIBS=ON,,"

# ----------------------------------------------------------------------------
EXTRA_OECMAKE += " \
    -DBUILD_REFERENCE=${SRCREV} \
"

# ----------------------------------------------------------------------------
FILES_${PN} += "${libdir}/*.so ${datadir}/WPEFramework/* /var/www/index.html"
FILES_${PN} += "${includedir}/WPEFramework/*"
FILES_${PN}-dev += "${libdir}/cmake/*"

INSANE_SKIP_${PN} += "libdir staticdev dev-so"
INSANE_SKIP_${PN}-dbg += "libdir"
