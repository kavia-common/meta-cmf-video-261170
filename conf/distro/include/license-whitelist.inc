#This file will be included for yocto versions - dunfell.
WHITELIST_GPL-3.0_dunfell_append = "${@bb.utils.contains('DISTRO_FEATURES', 'tdk_benchmark', ' ${MLPREFIX}glmark2', '', d)}"
