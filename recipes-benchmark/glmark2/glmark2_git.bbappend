require ${@bb.utils.contains('DISTRO_FEATURES', 'dunfell' ,'conf/distro/include/license-whitelist.inc', '', d)}

#Add only wayland-glesv2 for tdk benchmarking testing
PACKAGECONFIG = "${@bb.utils.contains('DISTRO_FEATURES', 'x11 opengl', 'x11-gles2', '', d)} \
                 ${@bb.utils.contains('DISTRO_FEATURES', 'wayland opengl', 'wayland-gles2', '', d)} \
                 ${@bb.utils.contains('DISTRO_FEATURES', 'dispmanx', 'dispmanx', '', d)} \
                 ${@bb.utils.contains('DISTRO_FEATURES', 'tdk_benchmark', ' wayland-glesv2  ', 'drm-gles2' , d)} \
                 "
