FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_remove = "git://github.com/rdkcentral/Thunder.git;protocol=git;branch=R4;name=thunder"
SRC_URI += "git://github.com/rdkcentral/Thunder.git;protocol=https;branch=R4;name=thunder"

# the default t4h remote.
SRC_URI += "file://rdkshell_keymapping.json"
SRC_URI += "file://PR_1510_change.patch"
SRC_URI += "file://PR_1514_changes.patch"
SRC_URI += "file://PR_1553_1535_changes.patch"
SRC_URI += "file://0001-Enable-Memcr-Hibernate-support.patch"
SRC_URI += "file://0001-Thunder-hibernate-configuration-PR-1642.patch"
EXTRA_OECMAKE += " -DUMASK=001 "

#Added for compilation error for undefined referrence
LDFLAGS += "-lsystemd -lpthread"

do_install_append() {
    install -D -m 0644 ${WORKDIR}/rdkshell_keymapping.json  ${D}${sysconfdir}
}

FILES_${PN} += "${sysconfdir}/rdkshell_keymapping.json"
