FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_remove = "git://github.com/rdkcentral/Thunder.git;protocol=git;branch=R4_4;name=thunder"
SRC_URI += "git://github.com/rdkcentral/Thunder.git;protocol=https;branch=R4_4;name=thunder"

# the default t4h remote.
SRC_URI += "file://rdkshell_keymapping.json"
#To do rebase patch for 4.4
SRC_URI += "file://PR_1510_change_R4_4.patch"
#SRC_URI += "file://PR_1514_changes.patch"
#SRC_URI += "file://PR_1553_1535_changes.patch"
SRC_URI += "file://0001-Thunder-hibernate-configuration-PR-1642.patch"
SRC_URI += "file://0001-Hibernate-abort-by-calling-wakeup-PR-1538.patch"
SRC_URI += "file://r4.4/wpeframework_persistentpathchanges.patch"
SRC_URI += "file://r4.4/R4.4.1_Process_container_compilation_fix_PR-1376-1441-1650.patch"
SRC_URI += "file://r4.4/0001-container_destroy_deadlock_fix_R4_4.patch"

PACKAGECONFIG[processcontainers]          = "-DPROCESSCONTAINERS=ON,-DPROCESSCONTAINERS=OFF,"
PACKAGECONFIG[processcontainers_dobby]    = "-DPROCESSCONTAINERS_DOBBY=ON,,dobby"

EXTRA_OECMAKE += " -DUMASK=001 "
EXTRA_OECMAKE += "${@bb.utils.contains('DISTRO_FEATURES', 'RDKTV_APP_HIBERNATE', ' -DHIBERNATESUPPORT=ON -DHIBERNATE_CHECKPOINTSERVER=ON ','',d)}"

#Added for compilation error for undefined referrence
LDFLAGS += "-lsystemd -lpthread"

do_install_append() {
    install -D -m 0644 ${WORKDIR}/rdkshell_keymapping.json  ${D}${sysconfdir}
}

FILES_${PN} += "${sysconfdir}/rdkshell_keymapping.json"
