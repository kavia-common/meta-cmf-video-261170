# 2 additional patch from LGI
FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://0041-qtdemux-senc-parser-parse-from-traf-box.patch"
SRC_URI_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'wpe-2.38', 'file://0011-matroskademux-Start-stream-time-at-zero-gst1.18.patch', '', d)}"
