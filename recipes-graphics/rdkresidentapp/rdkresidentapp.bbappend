FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-REFPLTV-1935-REFPLTV-1956-RPI-3-4-UI-does-not-load-o.patch;apply=no"

# we need to temporary patch the code for appmanager
do_appmanager_temp_patches() {
    cd ${S}
    if [ ! -e appmanager_temp_patch_applied ]; then
        bbnote "Patching 0001-REFPLTV-1935-REFPLTV-1956-RPI-3-4-UI-does-not-load-o.patch"
        patch -p1 < ${WORKDIR}/0001-REFPLTV-1935-REFPLTV-1956-RPI-3-4-UI-does-not-load-o.patch
        touch appmanager_temp_patch_applied
    fi
}
addtask appmanager_temp_patches after do_unpack before do_configure
