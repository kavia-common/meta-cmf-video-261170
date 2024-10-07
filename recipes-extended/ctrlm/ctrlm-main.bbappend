inherit breakpad-wrapper
inherit breakpad-logmapper

SRC_URI_append = " \
    ${CMF_GITHUB_ROOT}/control-vendor-rdk;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MAIN_BRANCH};destsuffix=git/cpc;name=ctrlm-vendor \
"
SRCREV_ctrlm-vendor = "${AUTOREV}"

DEPENDS_append = " ctrlm-headers xr-voice-sdk-headers"

# For IR key events passing empty
IR_INPUT_DEVICE_NAME = "'\"\"'"

INCLUDE_DIRS += " \
      	         -I=${includedir}/WPEFramework \
    	         -I=${includedir}/WPEFramework/core \
    		 "
# Set the THUNDER variable to true
THUNDER = "true"

EXTRA_OECMAKE_append = " -DCPC_ENABLED=ON"
EXTRA_OECMAKE_append = " -DBREAKPAD=ON"
EXTRA_OECMAKE_append = " -DRF4CE_PACKET_ANALYSIS=ON"

EXTRA_OECMAKE_append_dunfell = " -DDUNFELL_BUILD_SUPPORT=ON"

EXTRA_OECONF_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' --enable-ble', ' ', d)}"
DEPENDS_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' libevdev', ' ', d)}"
LDFLAGS_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' -levdev', ' ', d)}"

CXXFLAGS_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' -DCTRLM_NETWORK_BLE -DDEEPSLEEP_CLOSE_DB', '  -DCTRLM_HOST_DECRYPTION_NOT_SUPPORTED', d)}"

# Breakpad processname and logfile mapping
BREAKPAD_LOGMAPPER_PROCLIST = "controlMgr"
BREAKPAD_LOGMAPPER_LOGLIST = "ctrlm_log.txt"

TELEMETRY_SUPPORT = "true"

do_configure_append() {
    echo '{
    "voice" : {
    "url_src_ptt"                :  "avs://example.com",
    "server_hosts"               : [ "*localhost.test" ]
    }
    }' > ${CTRLM_CONFIG_OEM_ADD}
}
