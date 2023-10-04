require thunder-override.inc
FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI += "https://patch-diff.githubusercontent.com/raw/rdkcentral/Thunder/pull/1410.patch"
SRC_URI[sha256sum] = "9cb323ff9886ad997ee4d3fca3113bce76bf892fc040c84ad5943dc4c46016aa"
# the default t4h remote.
SRC_URI += "file://rdkshell_keymapping.json"

#Added for compilation error for undefined referrence
LDFLAGS += "-lsystemd -lpthread"

do_install_append() {
    install -D -m 0644 ${WORKDIR}/rdkshell_keymapping.json  ${D}${sysconfdir}
}

FILES_${PN} += "${sysconfdir}/rdkshell_keymapping.json"
