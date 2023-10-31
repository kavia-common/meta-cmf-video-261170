WPEFRAMEWORK_BINDING = "${@bb.utils.contains('DISTRO_FEATURES', 'prod', '127.0.0.1' , '0.0.0.0', d)}"

do_install_append(){
    install -d ${D}${systemd_unitdir}/system/wpeframework.service.d
    echo "[Service]" >> ${D}${systemd_unitdir}/system/wpeframework.service.d/wpeframework_kill.conf
    echo "ExecStopPost=-/usr/bin/killall -9 WPEProcess" >> ${D}${systemd_unitdir}/system/wpeframework.service.d/wpeframework_kill.conf
}

FILES_${PN} += "${systemd_unitdir}/system/wpeframework.service.d/wpeframework_kill.conf"
