BBMASK .= "|meta-rdk-restricted/recipes-raspberrypi/"
BBMASK .= "|meta-rdk-ext/recipes-extended/collectd/collectd_%.bbappend"

# The active bluez version for video is 5.48
BBMASK .= "|meta-rdk-ext/recipes-connectivity/bluez/bluez5_5.66.bb"
BBMASK .= "|openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.65.bb"

# The active rialto recipes are in meta-cmf-video. Masking the ones in meta-rdk-video
BBMASK .= "|meta-rdk-video/recipes-extended/rialto/"
