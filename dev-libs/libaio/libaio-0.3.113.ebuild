EAPI=8

LICENSE=""

DESCRIPTION="Asynchronous input/output library that uses the kernels native interface"

HOMEPAGE="https://pagure.io/libaio"

SRC_URI="https://pagure.io/libaio/archive/libaio-${PV}/libaio-${PV}.tar.gz"
# S="${WORKDIR}/${P}"

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="sys-libs/glibc"

# Build-time dependencies that are executed during the emerge process
BDEPEND=""

src_configure() { :; }

src_compile() {
    sed -i '/install.*libaio.a/s/^/#/' src/Makefile || die
    emake
}

src_test() {
    nonfatal emake -k partcheck
}

src_install() {
    emake DESTDIR="${D}" install
}
