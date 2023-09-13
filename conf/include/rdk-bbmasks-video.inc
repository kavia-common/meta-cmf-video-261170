BBMASK .= "|meta-rdk-restricted/recipes-raspberrypi/"
BBMASK .= "|meta-rdk-ext/recipes-extended/collectd/collectd_%.bbappend"

# The active bluez version for video is 5.48
BBMASK .= "|meta-rdk-ext/recipes-connectivity/bluez/bluez5_5.66.bb"

# The active rialto recipes are in meta-cmf-video. Masking the ones in meta-rdk-video
BBMASK .= "|meta-rdk-video/recipes-extended/rialto/"

# Stopgap for https://code.rdkcentral.com/r/c/rdk/components/generic/rdk-oe/meta-rdk-ext/+/85410
BBMASK += "${RDKROOT}/meta-rdk-ext/recipes-support/lvm2/lvm2_%.bbappend"