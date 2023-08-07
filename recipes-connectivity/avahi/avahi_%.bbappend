SYSTEMD_AUTO_ENABLE_${PN}-daemon = "${@bb.utils.contains('DISTRO_FEATURES', 'riot', 'enable', 'disable', d)}"
