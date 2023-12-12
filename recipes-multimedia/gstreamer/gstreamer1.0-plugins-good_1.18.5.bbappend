# 2 additional patch from LGI
FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

# Superseded by patch in DELIA-63811: Apple CBCS asset playback failure
# meta-rdk-ext/+/96066
#SRC_URI += "file://0040-qtdemux-senc-parser-handle-empty-iv.patch"

SRC_URI += "file://0041-qtdemux-senc-parser-parse-from-traf-box.patch"
