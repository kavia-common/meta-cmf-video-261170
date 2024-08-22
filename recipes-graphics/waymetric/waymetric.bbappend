do_install_append () {
   if ${@bb.utils.contains('DISTRO_FEATURES', 'tdk_standalone', 'true', 'false', d)}; then
        echo "Installing waymetric..."
        install -d  ${D}${libdir}
        install -m755 ${B}/waymetric ${D}${libdir}/
   fi
}

FILES_${PN}_append = "${@bb.utils.contains('DISTRO_FEATURES','tdk_standalone','/usr/bin/waymetric /usr/lib/waymetric','',d)}"
