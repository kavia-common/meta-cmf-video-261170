WPEFRAMEWORK_BINDING = "${@bb.utils.contains('DISTRO_FEATURES', 'prod', '127.0.0.1' , '0.0.0.0', d)}"
