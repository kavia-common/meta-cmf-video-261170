FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI += "file://community_defaults.json"
SRC_URI += "file://0001_multi_user_target_added_to_parodus_service.patch;apply=no"
SRC_URI += "file://0002_Change_DNS_text_URL_inside_startparodus_script.patch;apply=no"

SRC_URI += "${CMF_GITHUB_ROOT}/tr69-datamodel;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MAIN_BRANCH};destsuffix=git/tr69-datamodel;name=datamodel"
SRCREV_datamodel = "v1.0.1"
SRCREV_FORMAT = "tr69generic_datamodel"

inherit coverity

DEPENDS_append = " python3-lxml-native"

DEPENDS_append_hybrid = " netsrvmgr"
RDEPENDS_${PN}_append_hybrid += " netsrvmgr"

DEPENDS_remove_ipclient = "storagemanager"

CPPFLAGS_remove_ipclient = "-DMEDIA_CLIENT"

PACKAGECONFIG_remove_ipclient = "sdcard"

do_tr69hostif_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching 0001_multi_user_target_added_to_parodus_service.patch"
        patch -p1 < ${WORKDIR}/0001_multi_user_target_added_to_parodus_service.patch
        bbnote "Patching 0002_Change_DNS_text_URL_inside_startparodus_script.patch"
        patch -p1 < ${WORKDIR}/0002_Change_DNS_text_URL_inside_startparodus_script.patch
        touch patch_applied
    fi
}
addtask tr69hostif_patches after do_unpack do_patch before do_configure

do_install_append () {
   install -d ${D}${sysconfdir}
   install -m 0644 ${S}/tr69-datamodel/generic/data-model.xml  ${D}${sysconfdir}/data-model.xml
   install -m 0755 ${WORKDIR}/community_defaults.json  ${D}${sysconfdir}/partners_defaults.json
   sed -i 's|"ServerIP":.*|"ServerIP": "http://54.148.37.189:8080",|g' ${D}${sysconfdir}/webpa_cfg.json
}
FILES_${PN} += "/etc/data-model.xml"
