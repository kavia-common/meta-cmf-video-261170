FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://AMLS905X4-1743-Fix-for-storageMgrMain-crash.patch;apply=no"

do_storagemanager_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching AMLS905X4-1743-Fix-for-storageMgrMain-crash.patch"
        patch -p1 < ${WORKDIR}/AMLS905X4-1743-Fix-for-storageMgrMain-crash.patch
        touch patch_applied
    fi
}

addtask storagemanager_patches after do_unpack do_patch before do_configure
