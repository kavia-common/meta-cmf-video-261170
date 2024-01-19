DEPENDS_append_client = "${@bb.utils.contains('DISTRO_FEATURES', 'tdk_standalone', '', ' xupnp ', d)}"

DEPENDS_remove_client = " servicemanager"
DEPENDS_remove_hybrid = " servicemanager"

export MAX_NUM_TUNERS ?= "4"

do_install_prepend () {
    sed -e "s@\[Service\]@\[Service\]\nEnvironment=\"TDK_OFFPLANT=TRUE\"\nExecStartPre=\/bin\/sh -c \'touch /tmp/estbconfigsettings.bin\'\nExecStartPre=\/bin\/sh -c \'touch /tmp/ip_acquired\'\nExecStartPost=\/bin\/sh -c \'touch /tmp/estb_ipv4\'@" -i ${S}/tdk.service
}

inherit coverity
