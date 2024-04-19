FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

PACKAGECONFIG[cbcs]       = "rdk_enable_cbcs=true,rdk_enable_cbcs=false,,"
PACKAGECONFIG_append = " cbcs"

#fix for libloader-app package failed during jenkins build.
SRC_URI_append_kirkstone = " file://0001-RDKVREFPLT-1606-libloader-app-package-failed-during-.patch"
