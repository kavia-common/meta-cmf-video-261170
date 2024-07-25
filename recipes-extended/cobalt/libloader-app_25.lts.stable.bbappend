FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

#fix for libloader-app package failed during jenkins build.
SRC_URI_append_kirkstone = " file://0001-RDKVREFPLT-1606-libloader-app-package-failed-during-.patch"
