# Enabling distro related to containerization from a generic layer as this is a default security feature for all platforms
DISTRO_FEATURES_append = " DOBBY_CONTAINERS"
DISTRO_FEATURES_append = " DAC-sec"
DISTRO_FEATURES_remove_ipclient = "DAC-sec"

DISTRO_FEATURES_append = " build_rfc_enabled"

# Disable lxc-container-generator warnings
DISTRO_FEATURES_NATIVE_append = " disable-lxcgen-warnings"

# Youtube 2024 migration
PREFERRED_VERSION_libcobalt ?= "24.lts.stable"
DISTRO_FEATURES_append = " cobalt-24"

PREFERRED_VERSION_libloader-app = "${@bb.utils.contains('DISTRO_FEATURES', 'cobalt-25', '25.lts%' , bb.utils.contains('DISTRO_FEATURES', 'cobalt-24', '24.lts%', '23.lts%', d), d)}"

PREFERRED_VERSION_cobalt-evergreen-pbt = "${@bb.utils.contains('DISTRO_FEATURES', 'cobalt-25', '5.%' , bb.utils.contains('DISTRO_FEATURES', 'cobalt-24', '4.%', '3.%', d), d)}"

#Enabling distro related to apparmor from a generic layer as this is a default security feature for all platforms
DISTRO_FEATURES_append = " apparmor"

#Ripple 2.0 support for firebolt API support RDKVREL-5
DISTRO_FEATURES_append = " ripple2.0"

# Device Automation Bus support for YT24
DISTRO_FEATURES_append = " enable-dab"

# Build tip of rialto
DISTRO_FEATURES_append = " rialto_head"

#Enable syslog-ng as logging framework
DISTRO_FEATURES_append = " syslog-ng"
DISTRO_FEATURES_remove_camera = "syslog-ng"

RUSTVERSION_kirkstone ?= "1.71%"

# Enabling distro for memcr support
DISTRO_FEATURES_append = " RDKTV_APP_HIBERNATE"
