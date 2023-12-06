SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/gst_svp_ext/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=gst"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/gst_svp_ext;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=gst"

inherit coverity

CXXFLAGS += " -I${S}"

do_compile_prepend () {
        oe_runmake -C ${S} -f Makefile cleanall
}
