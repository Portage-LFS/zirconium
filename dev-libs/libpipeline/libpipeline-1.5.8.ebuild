EAPI=8

LICENSE=""

DESCRIPTION="A library for manipulating pipelines of subprocesses in a flexible and convenient way."

HOMEPAGE="https://libpipeline.nongnu.org/"

SRC_URI="https://download.savannah.gnu.org/releases/libpipeline/libpipeline-${PV}.tar.gz"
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

src_configure() {
    ${S}/configure --prefix=/usr
}

src_compile() {
    emake
}

src_test() {
    emake check
}

src_install() {
    emake DESTDIR="${D}" install
}
