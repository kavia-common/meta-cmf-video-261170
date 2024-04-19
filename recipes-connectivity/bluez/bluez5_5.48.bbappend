
FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI_remove += " file://0002-Fixing-connection-failure-due-to-CVE-2020-0556.patch"
SRC_URI_append_dunfell = " file://0001-RDK-fix-issue-in-bluez5.48-1-1.patch"

