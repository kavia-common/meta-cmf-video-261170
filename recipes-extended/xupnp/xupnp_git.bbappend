DEPENDS_append_hybrid = " rfc wdmp-c libgpg-error libsyswrapper "
CFLAGS_hybrid += " -I${PKG_CONFIG_SYSROOT_DIR}/$(includedir)/wdmp-c"
LDFLAGS_hybrid += "-lrfcapi -lsecure_wrapper"

DEPENDS_append_client = " rfc wdmp-c libgpg-error libsyswrapper "
CFLAGS_client += " -I${PKG_CONFIG_SYSROOT_DIR}/$(includedir)/wdmp-c"
LDFLAGS_client += "-lrfcapi -lsecure_wrapper"

CFLAGS_append_kirkstone = " -fcommon"
