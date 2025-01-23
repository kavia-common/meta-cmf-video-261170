FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI_append = " file://sp_cfg/"

do_install_class-target () {
    install -d ${D}/etc/apparmor/earlypolicy/
    install -d ${STAGING_DIR_NATIVE}/usr/share/service_profiles/
    install -d ${D}/etc/apparmor/aa_profiles/

    # We rely on the image recipe to compile profiles located in <rootfs>/etc/apparmor/aa_profiles. 
    python3 ${WORKDIR}/serviceprofile_parse/parse.py ${WORKDIR}/sp_cfg/rdkv/ ${STAGING_DIR_NATIVE}/usr/share/service_profiles/
    cp -fr ${STAGING_DIR_NATIVE}/usr/share/service_profiles/* ${D}/etc/apparmor/aa_profiles/
}
