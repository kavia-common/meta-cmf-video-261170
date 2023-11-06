RIPPLE_BRANCH = "main"
RIPPLE_VERSION = "1.0.0"
CARGO_SRC_DIR = ""

# services inherited
inherit systemd cargo crate-fetch

#dependencies from crates.io
require include/firebolt-dependencies.inc

#Dependency for cryptographic operations
DEPENDS += " openssl"

#Source code details
OPEN_RIPPLE_SRCVER_RELEASE="ripple-1.0.0"

OPEN_RIPPLE_SRCURI = "gitsm://github.com/rdkcentral/Ripple.git;protocol=https;branch=${RIPPLE_BRANCH};name=rmain;destsuffix=Ripple"
OPEN_RIPPLE_SRCVER = "${@bb.utils.contains('DISTRO_FEATURES','FIREBOLT_RIPPLE_EDGE','${AUTOREV}','${OPEN_RIPPLE_SRCVER_RELEASE}',d)}"
OPEN_RIPPLE_S="${WORKDIR}/Ripple"

