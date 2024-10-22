FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://prepareWpaSuppConfig.sh"

FILES_${PN} += "/lib/rdk/prepareWpaSuppConfig.sh"

do_configure_append () {
 # P2P (Wi-Fi Direct)
 # This used to enable P2P support in wpa_supplicant.
 # CONFIG_WIFI_DISPLAY can be used to enable Wi-Fi Direct extensions for P2P using an external
 # Cofigured by default above CONFIG_DRIVER_NL80211=y, CONFIG_CTRL_IFACE=y, CONFIG_WPS=y
 
 sed -i -- 's/#CONFIG_AP=y/\CONFIG_AP=y/' wpa_supplicant/.config
 sed -i -- 's/#CONFIG_P2P=y/\CONFIG_P2P=y/' wpa_supplicant/.config
 sed -i -- 's/#CONFIG_WIFI_DISPLAY=y/\CONFIG_WIFI_DISPLAY=y/' wpa_supplicant/.config
}

do_install_append() {
        install -d ${D}/lib/rdk/
        install -m 0755 ${WORKDIR}/prepareWpaSuppConfig.sh ${D}/lib/rdk/
}
