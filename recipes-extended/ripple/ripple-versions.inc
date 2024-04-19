RIPPLE_BRANCH = "1.2.0.rc"
RIPPLE_VERSION = "1.2.0"
CARGO_SRC_DIR = ""

# services inherited
inherit systemd cargo

do_compile[network] = "1"

do_compile[network] = "1"

#dependencies from crates.io
require include/firebolt-dependencies.inc

#Dependency for cryptographic operations
DEPENDS += " openssl"

#Source code details
OPEN_RIPPLE_SRCVER_RELEASE = "ripple-1.2.0"
RIPPLE_BRANCH = "${@bb.utils.contains('DISTRO_FEATURES','FIREBOLT_RIPPLE_EDGE', 'main','1.2.0.rc',d)}"

OPEN_RIPPLE_SRCURI = "gitsm://github.com/rdkcentral/Ripple.git;protocol=https;branch=${RIPPLE_BRANCH};name=rmain;destsuffix=Ripple"
OPEN_RIPPLE_SRCVER = "${@bb.utils.contains('DISTRO_FEATURES','FIREBOLT_RIPPLE_EDGE','${AUTOREV}','${OPEN_RIPPLE_SRCVER_RELEASE}',d)}"
OPEN_RIPPLE_S="${WORKDIR}/Ripple"

