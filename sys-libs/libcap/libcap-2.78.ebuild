EAPI=8

DESCRIPTION="The Libcap package implements the userspace interface to the POSIX 1003.1e capabilities available in Linux kernels."

SRC_URI="https://www.kernel.org/pub/linux/libs/security/linux-privs/libcap2/libcap-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

IUSE=""

SLOT="0"

KEYWORDS="amd64"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND=""

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() { :; }

src_compile() {
    sed -i '/install -m.*STA/d' libcap/Makefile
    emake prefix=/usr lib=lib
}

src_test() {
    nonfatal emake test
}

src_install() {
    emake DESTDIR="${D}" lib=lib install
}
