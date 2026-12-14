EAPI=8

DESCRIPTION="The Diffutils package contains programs that show the differences between files or directories."

HOMEPAGE="https://www.gnu.org/software/diffutils/"

SRC_URI="https://mirror.csclub.uwaterloo.ca/gnu/diffutils/diffutils-${PV}.tar.xz"
# S="${WORKDIR}/${P}"

LICENSE=""

SLOT="0"

KEYWORDS="amd64"

IUSE="test"

# RESTRICT="strip"

# Run-time dependencies. Must be defined to whatever this depends on to run.
RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system
DEPEND="
    sys-libs/glibc
"

# Build-time dependencies that are executed during the emerge process
BDEPEND="
    dev-util/gperf
    dev-lang/python
"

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
