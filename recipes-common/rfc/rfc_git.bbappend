FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-RFC_control_via_xconf.patch;apply=no"
SRC_URI += "file://0001-RFC-toggle-workaround-RFCbase.patch;apply=no"

do_rfc_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching 0001-RFC_control_via_xconf"
        patch -p1 < ${WORKDIR}/0001-RFC_control_via_xconf.patch
        touch patch_applied
    fi
    if [ ! -e patch_applied_workaround_toggle ]; then
        bbnote "Patching 0001-RFC-toggle-workaround-RFCbase.patch"
        patch -p1 < ${WORKDIR}/0001-RFC-toggle-workaround-RFCbase.patch
        touch patch_applied_workaround_toggle
    fi
}

addtask rfc_patches after do_unpack do_patch before do_configure

