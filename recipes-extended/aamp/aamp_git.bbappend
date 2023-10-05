# bb file in meta-rdk-video points to CMF repository
AAMP_RELEASE_TAG_NAME = "${RDK_GIT_BRANCH}"

SRCREV_aamp = "${AUTOREV}"

DEPENDS += "iarmbus"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' systemd', '', d)}"

CXXFLAGS_append = " -I=${includedir}/rdk/iarmbus/"
CXXFLAGS_append = " -I=${includedir}/rdk/iarmmgrs-hal"

LDFLAGS += "-lpthread -lIARMBus"
LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' -lsystemd', '', d)}"

inherit coverity

do_install_prepend() {
    if [ ! -d ${S}/../build ]
    then
        install -d ${S}/../build
        if [ ! -f ${S}/../build/aamp-cli ]
        then
            install -m 0755 ${B}/aamp-cli ${S}/../build
        fi
    fi
}
