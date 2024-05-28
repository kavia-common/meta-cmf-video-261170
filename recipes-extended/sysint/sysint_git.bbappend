FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sysint/generic;module=.;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=sysintgeneric"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/opensource/sysint;module=.;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=sysintgeneric"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sysint/devices/${SYSINT_DEVICE};module=.;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/device;name=sysintdevice"
SRC_URI += "${CMF_GIT_ROOT}/rdk/devices/opensource/intel-x86-pc/emulator/sysint;module=.;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/device;name=sysintdevice"

SRC_URI += "file://after_dumplog.conf"
SRC_URI += "file://after_syslog-ng.conf"
SRC_URI += "file://0001-RDKDEV-760-Fix-UUID-retrieve-logic.patch;apply=no"
SRC_URI += "file://0001_deletepreviouslogs.patch;apply=no"
SRC_URI += "file://0001-Support-for-ripple.patch;apply=no"
SRC_URI += " file://0001-Image_upgrade_workaround_peripheral_firmware_dndl.patch;apply=no"
#SRC_URI += " file://0001-Image_upgrade_workaround_deviceInitiatedFWDnld_fix.patch;apply=no"

addtask sysint_patches after do_unpack do_patch before do_configure

do_sysint_patches() {
    cd ${S}/../
    if [ ! -e patch_applied ]; then
        bbnote "Patching 0001-RDKDEV-760-Fix-UUID-retrieve-logic.patch from '${S}/../'"
        patch -p1 < ${WORKDIR}/0001-RDKDEV-760-Fix-UUID-retrieve-logic.patch
        touch patch_applied
    fi
    if [ ! -e delprevlogspatch_applied ]; then
        bbnote "Patching 0001_deletepreviouslogs.patch from '${S}/../'"
        patch -p1 < ${WORKDIR}/0001_deletepreviouslogs.patch
        touch delprevlogspatch_applied
    fi
    if [ ! -e ripplespatch_applied ]; then
        bbnote "Patching 0001-Support-for-ripple.patch from '${S}/../'"
        patch -p1 < ${WORKDIR}/0001-Support-for-ripple.patch
        touch ripplespatch_applied
    fi
    if [ ! -e image_upgradepatch_applied ]; then
        bbnote "Patching 0001-Image_upgrade_workaround_peripheral_firmware_dndl.patch from '${S}/../'"
        patch -p1 < ${WORKDIR}/0001-Image_upgrade_workaround_peripheral_firmware_dndl.patch
        touch image_upgradepatch_applied
    fi
 #   if [ ! -e image_upgradefixpatch_applied ]; then
  #      bbnote "Patching 0001-Image_upgrade_workaround_deviceInitiatedFWDnld_fix.patch from '${S}/../'"
   #     patch -p1 < ${WORKDIR}/0001-Image_upgrade_workaround_deviceInitiatedFWDnld_fix.patch
    #    touch image_upgradefixpatch_applied
    #fi
}

do_install_append() {
   install -d ${D}/home/root/authService
   install -d ${D}${systemd_unitdir}/system
   install -m 0755 ${S}/../lib/rdk/insertPartnerId.sh ${D}${base_libdir}/rdk
   install -m 0644 ${S}/../systemd_units/container-setup.service ${D}${systemd_unitdir}/system
}

do_install_append_client() {
    if [ -f ${D}${systemd_unitdir}/system/virtual-moca-iface.service ]; then
        rm ${D}${systemd_unitdir}/system/virtual-moca-iface.service
    fi
}

do_install_append_hybrid() {
  install -m 0644 ${S}/../systemd_units/dnsmerge-udhcpc.path ${D}${systemd_unitdir}/system
  install -m 0644 ${S}/../systemd_units/dnsmerge-upnp.path ${D}${systemd_unitdir}/system
  install -m 0644 ${S}/../systemd_units/dnsmerge@.service ${D}${systemd_unitdir}/system
}

SYSTEMD_SERVICE_${PN}_remove_client = "virtual-moca-iface.service"
SYSTEMD_SERVICE_${PN} += "container-setup.service"

SYSTEMD_SERVICE_${PN}_append_hybrid = " dnsmerge-udhcpc.path"
SYSTEMD_SERVICE_${PN}_append_hybrid = " dnsmerge-upnp.path"
SYSTEMD_SERVICE_${PN}_append_hybrid = " dnsmerge@.service"

FILES_${PN} += "/home/root/authService/"
