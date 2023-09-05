BBMASK .= "|meta-rdk-restricted/recipes-raspberrypi/"
BBMASK .= "|meta-rdk-ext/recipes-extended/collectd/collectd_%.bbappend"

# Stopgap for https://code.rdkcentral.com/r/c/rdk/components/generic/rdk-oe/meta-rdk-ext/+/85410
BBMASK += "${RDKROOT}/meta-rdk-ext/recipes-support/lvm2/lvm2_%.bbappend"