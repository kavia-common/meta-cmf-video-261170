FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_remove = "git://github.com/rdkcentral/rdkservices.git;protocol=git;branch=main"
SRC_URI += " git://github.com/rdkcentral/rdkservices.git;protocol=https;branch=main"
SRC_URI += " file://warehouse-rdkservices.patch"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'tinyrdk', ' file://0002-Listen-to-keyevents.patch','', d)}"
SRC_URI += " file://0003-Update-WebKitBrowser-useragent-deails-in-system-plugin-platformcapsdata-file.patch"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'riot', ' file://0005-Introduce-RIoTControl-plugin-To-Community.patch','', d)}"
SRC_URI += " file://rdkshell-changes-crash.patch"
SRC_URI += " file://0001-OCDM-plugin-startup-failure.patch"
SRC_URI += "file://BCM72180-483_DeviceIdentification_deviceId_acquisition.patch"
SRC_URI += "file://0001-callsign-updation-PR-5504.patch"
SRC_URI += "file://0001-RDKVREFPLT-2768-Adding-Youtube-and-Amazon-callsign-PR-5609.patch"
SRC_URI += "file://0001-Use-JSOn-Direct-calls-to-resolve-UI-bootup.patch"
SRC_URI += "file://Adding-callsign-to-Hibernate-and-Restore-PR-5857.patch"
SRC_URI += "file://0001-To-resolve-Xcast-crash-issue.patch"

inherit coverity
#Common package config for all accelerator and rpi devices
PACKAGECONFIG_remove =  " \
			activitymonitor stateobserver \
			${@bb.utils.contains('DISTRO_FEATURES', 'rdk-tv', '',' hdmiinput avinput', d)} \
			${@bb.utils.contains_any('DISTRO_FEATURES', 'wpe_r4 wpe_r4_4', 'performancemetrics ', '', d)} \
			"

PACKAGECONFIG_append =  " ${@bb.utils.contains('DISTRO_FEATURES', 'wifi',              ' wifimanager', ' ', d)} "
PACKAGECONFIG_append =  " deviceinfo playerinfo displayinfo usbaccess communitydevicetype rdkservices-screencapture"

EXTRA_OECMAKE += " \
    -DPLUGIN_DISPLAYSETTINGS_AUTOSTART=true \
    -DPLUGIN_SYSTEM_AUTOSTART=true \
    "

EXTRA_OECMAKE += "${@bb.utils.contains('DISTRO_FEATURES', 'RDKTV_APP_HIBERNATE', ' -DPLUGIN_HIBERNATESUPPORT=ON -DPLUGIN_HIBERNATE_NATIVE_APPS_ON_SUSPENDED=ON','',d)}"

PACKAGECONFIG[systemservices_thermalprotection] = "-DBUILD_ENABLE_THERMAL_PROTECTION=ON,,,"

PACKAGECONFIG[rdkservicestest]      = "-DRDK_SERVICES_TEST=ON,,gtest"

RIOTCONTROL_AUTOSTART ?= "true"
PACKAGECONFIG[riot] = " -DPLUGIN_RIOTCONTROL=ON \
                                        -DPLUGIN_RIOTCONTROL_AUTOSTART=${RIOTCONTROL_AUTOSTART} \
				       , -DPLUGIN_RIOTCONTROL=OFF, avahi,libavahi-client"
PACKAGECONFIG_append = "${@bb.utils.contains('DISTRO_FEATURES', 'riot', ' riot', '', d)}"

PACKAGECONFIG_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'enable-rdkv-bt-voice', 'voiceremotecontrol', '', d)} "
PACKAGECONFIG[voiceremotecontrol] = "-DPLUGIN_REMOTECONTROL=ON, -DPLUGIN_REMOTECONTROL=OFF, ctrlm iarmmgrs iarmbus, ctrlm iarmmgrs iarmbus"

PACKAGECONFIG[rialto] = "-DRIALTO_FEATURE=ON, -DRIALTO_FEATURE=OFF, rialto-servermanager-lib"
PACKAGECONFIG[messagecontrol] = "-DPLUGIN_MESSAGECONTROL=ON,-DPLUGIN_MESSAGECONTROL=OFF,wpeframework-interfaces,wpeframework-interfaces"
PACKAGECONFIG_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'rialto', 'rialto', '', d)}"

PACKAGECONFIG_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ctrlm', '', 'remotecontrol', d)}"

PACKAGECONFIG_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'wpe_r4_4', 'messagecontrol', '', d)}"

MONITOR_PLUGIN_ARGS                += " \
                                       -DPLUGIN_COBALT=ON \
                                       -DPLUGIN_WEBKITBROWSER_APPS=ON \
                                       -DPLUGIN_TESTUTILITY=ON \
                                       -DPLUGIN_WEBKITBROWSER_RESIDENT_APP=ON \
                                       -DPLUGIN_MONITOR_WEBKITBROWSER=ON \
                                       "

PACKAGECONFIG[communitydevicetype] = "-DENABLE_COMMUNITY_DEVICE_TYPE=ON, -DENABLE_COMMUNITY_DEVICE_TYPE=OFF, ,"
PACKAGECONFIG += " \
 ${@bb.utils.contains('DISTRO_FEATURES', 'DOBBY_CONTAINERS', 'ocicontainer', '', d)} \
 "

EXTRA_OECMAKE += " \
    -DPLUGIN_SYSTEMSERVICE_STARTUPORDER=2 \
    -DPLUGIN_WAREHOUSE_AUTOSTART=true \
    "

DEPENDS_remove_ipclient = "audiocapturemgr"
DEPENDS_remove_ipclient = "storagemanager"

do_install_append () {
      sed -i 's/\"assign\":\ \[/\"assign\":\ \[{\"url\":\"\*:\/\/apps.rdkcentral.com\",\"role\":\"privileged\"},/' ${D}${sysconfdir}/thunder_acl.json
}

CXXFLAGS += " -I${STAGING_DIR_TARGET}${includedir}/rdk/iarmbus "
CXXFLAGS += "-DXCAST_ENABLED_BY_DEFAULT_IN_STANDBY"

DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'ctrlm', ' ctrlm-headers', '', d)}"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'ctrlm', ' ctrlm-main', '', d)}"
