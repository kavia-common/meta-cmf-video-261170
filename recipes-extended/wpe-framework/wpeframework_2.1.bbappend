require thunder-override.inc
FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'DOBBY_CONTAINERS','file://0001-processcontainer-build-error-fix.patch', '',d)}"

# the default t4h remote.
SRC_URI += "file://rdkshell_keymapping.json"

#Added for compilation error for undefined referrence
LDFLAGS += "-lsystemd -lpthread"

do_install_append() {
    install -D -m 0644 ${WORKDIR}/rdkshell_keymapping.json  ${D}${sysconfdir}
}

FILES_${PN} += "${sysconfdir}/rdkshell_keymapping.json"
