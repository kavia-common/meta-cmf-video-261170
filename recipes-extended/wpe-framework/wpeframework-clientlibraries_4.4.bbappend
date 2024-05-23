FILESEXTRAPATHS_prepend := "${THISDIR}/wpeframework:"
SRC_URI_remove = "git://github.com/rdkcentral/ThunderClientLibraries.git;protocol=git;branch=R4_4;name=wpeframework-clientlibraries"
SRC_URI += "git://github.com/rdkcentral/ThunderClientLibraries.git;protocol=https;branch=R4_4;name=wpeframework-clientlibraries"
SRCREV_FORMAT = "wpeframework-clientlibraries"

#To fix compilation error while building cryptography test apps
SRC_URI += "file://wpe-cli-AddRefAPI-changes_R4_4.patch"

EXTRA_OECMAKE += " -DUSE_PROVISIONING=OFF "
