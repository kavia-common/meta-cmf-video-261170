FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_remove = "git://github.com/rdkcentral/Thunder.git;protocol=git;branch=R4_4;name=thunder"
SRC_URI += "git://github.com/rdkcentral/Thunder.git;protocol=https;branch=R4_4;name=thunder"

# the default t4h remote.
SRC_URI += "file://rdkshell_keymapping.json"
#To do rebase patch for 4.4
SRC_URI += "file://PR_1510_change_R4_4.patch"
#SRC_URI += "file://PR_1514_changes.patch"
#SRC_URI += "file://PR_1553_1535_changes.patch"
SRC_URI += "file://0001-Hibernate-abort-by-calling-wakeup-PR-1538.patch"

PACKAGECONFIG_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'DOBBY_CONTAINERS','processcontainers processcontainers_dobby', '',d)}"

EXTRA_OECMAKE += " -DUMASK=001 "
EXTRA_OECMAKE += "${@bb.utils.contains('DISTRO_FEATURES', 'RDKTV_APP_HIBERNATE', ' -DHIBERNATESUPPORT=ON -DHIBERNATE_CHECKPOINTSERVER=ON ','',d)}"

#Added for compilation error for undefined referrence
LDFLAGS += "-lsystemd -lpthread"

do_install_append() {
    install -D -m 0644 ${WORKDIR}/rdkshell_keymapping.json  ${D}${sysconfdir}
}

FILES_${PN} += "${sysconfdir}/rdkshell_keymapping.json"
